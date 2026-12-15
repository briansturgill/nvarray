# nvarray full benchmark (x86_64, linux)

Measured on Bill-WSL with Clang 21.1.8 and NumPy 2.5.5 using the shared-transcendentals integration worktree after the six-function portable table correction. Source archive SHA-256 prefix `9f2cc1cf1dfc`.

**2026-12-15 11:39 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1921/1997**
Median nvarray vs NumPy: **2.64× faster** · Average nvarray vs NumPy: **4.93× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 850.0 | 2,370.0 | 2.79× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 880.0 | 2,380.1 | 2.70× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 870.0 | 2,330.0 | 2.68× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 900.0 | 2,280.0 | 2.53× slower |
| ceil **NumPy wins** | 1,024 elements | 662.7 | 1,624.0 | 2.45× slower |
| floor **NumPy wins** | 1,024 elements | 748.0 | 1,787.9 | 2.39× slower |
| trunc **NumPy wins** | 1,024 elements | 857.5 | 1,989.0 | 2.32× slower |
| rint **NumPy wins** | 1,024 elements | 758.5 | 1,618.5 | 2.13× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 22,005.3 | 39,475.5 | 1.79× slower |
| pow **NumPy wins** | 1,024 elements | 14,357.2 | 25,489.3 | 1.78× slower |
| power **NumPy wins** | 1,024 elements | 14,349.2 | 25,468.3 | 1.77× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,715.2 | 20,380.3 | 1.49× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,385.1 | 16,455.2 | 1.45× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,870.2 | 18,350.3 | 1.43× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,200.0 | 24,501.0 | 1.35× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 2,020.0 | 2,690.1 | 1.33× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,290.2 | 12,220.1 | 1.32× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,800.0 | 24,600.0 | 1.31× slower |
| 2D arctan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,100.0 | 1,400.0 | 1.27× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 743.9 | 944.3 | 1.27× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 722.4 | 903.1 | 1.25× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,300.0 | 19,100.5 | 1.25× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,300.5 | 19,001.0 | 1.24× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,490.1 | 9,290.1 | 1.24× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,600.0 | 16,700.0 | 1.23× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 734.0 | 893.7 | 1.22× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 728.4 | 881.5 | 1.21× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 2,900.0 | 1.21× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,901.0 | 20,400.0 | 1.21× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,205.6 | 7,381.1 | 1.19× slower |
| right shift **NumPy wins** | 1,024 elements | 847.8 | 1,004.7 | 1.19× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 761.6 | 901.6 | 1.18× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,050.0 | 16,400.0 | 1.17× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,957.1 | 8,113.6 | 1.17× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,200.0 | 16,501.0 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,400.0 | 20,200.5 | 1.16× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 778.9 | 903.2 | 1.16× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 882.6 | 1,022.6 | 1.16× slower |
| asarray **NumPy wins** | 1,024 elements | 110.5 | 128.0 | 1.16× slower |
| log **NumPy wins** | 1,024 elements | 5,880.1 | 6,799.1 | 1.16× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 766.8 | 883.9 | 1.15× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 788.0 | 901.6 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,500.0 | 17,700.0 | 1.14× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,300.5 | 21,850.5 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,700.5 | 17,700.5 | 1.13× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 15,100.0 | 17,000.0 | 1.13× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 7,850.1 | 8,760.2 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,200.0 | 20,300.5 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,400.0 | 20,500.5 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,200.0 | 17,800.0 | 1.10× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,300.0 | 17,900.0 | 1.10× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,460.1 | 11,480.2 | 1.10× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,660.2 | 10,595.1 | 1.10× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,850.5 | 21,650.5 | 1.09× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,201.0 | 20,800.0 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,500.0 | 17,801.0 | 1.08× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,200.0 | 21,700.0 | 1.07× slower |
| arctan **NumPy wins** | 1,024 elements | 6,887.6 | 7,394.1 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,400.5 | 17,400.0 | 1.06× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 21,400.3 | 22,645.3 | 1.06× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,100.0 | 14,901.0 | 1.06× slower |
| true divide **NumPy wins** | 1,024 elements | 935.5 | 978.9 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 109.5 | 114.5 | 1.05× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,540.0 | 1,610.0 | 1.05× slower |
| log10 **NumPy wins** | 1,024 elements | 9,280.1 | 9,677.1 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 109.5 | 113.5 | 1.04× slower |
| vecdot **NumPy wins** | 1,024 elements | 963.0 | 997.0 | 1.04× slower |
| divide **NumPy wins** | 1,024 elements | 1,035.1 | 1,070.5 | 1.03× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 16,880.2 | 17,375.2 | 1.03× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 667.0 | 677.0 | 1.01× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,800.0 | 15,000.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 82.6 | 82.7 | 1.00× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,100.0 | 2,100.5 | 1.00× slower |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,100.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| isinf | 1,024 elements | 723.0 | 720.5 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 83.5 | 83.0 | 1.01× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,660.1 | 4,605.1 | 1.01× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,890.1 | 8,750.1 | 1.02× faster |
| isfinite | 1,024 elements | 723.5 | 712.0 | 1.02× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,800.0 | 13,501.0 | 1.02× faster |
| Output reuse: exp | 512 × 3, float64 | 7,390.1 | 7,220.1 | 1.02× faster |
| Output reuse: log1p | 8 × 3, float64 | 600.0 | 585.0 | 1.03× faster |
| log1p | 1,024 elements | 8,662.1 | 8,408.1 | 1.03× faster |
| expm1 | 1,024 elements | 6,014.6 | 5,819.1 | 1.03× faster |
| exp | 1,024 elements | 5,857.6 | 5,663.6 | 1.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,550.1 | 8,210.2 | 1.04× faster |
| Array method: tolist | 1,024 elements | 25,880.8 | 24,832.3 | 1.04× faster |
| fmin.different | 1,024 elements | 844.5 | 809.5 | 1.04× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,300.0 | 13,700.0 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 19,350.5 | 18,500.0 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 139,557.8 | 132,985.7 | 1.05× faster |
| Arguments: asarray copy | 512 × 3, float64 | 190.0 | 180.1 | 1.05× faster |
| Arguments: asarray copy | 8 × 3, float64 | 190.0 | 180.0 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 190.0 | 180.0 | 1.06× faster |
| integer operator.equal | 1,024 elements, int64 | 725.6 | 687.3 | 1.06× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,435.0 | 2,290.0 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 117,215.5 | 110,165.9 | 1.06× faster |
| operator.left shift | 1,024 elements | 798.0 | 748.3 | 1.07× faster |
| integer not equal | 1,024 elements, int64 | 713.6 | 667.8 | 1.07× faster |
| logical not | 1,024 elements | 1,213.9 | 1,135.7 | 1.07× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,800.0 | 18,500.0 | 1.07× faster |
| asarray | 3 elements | 127.0 | 118.5 | 1.07× faster |
| Array method: tolist | 3 elements | 216.1 | 200.9 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 279.4 | 259.5 | 1.08× faster |
| integer operator.not equal | 1,024 elements, int64 | 738.6 | 682.3 | 1.08× faster |
| Output reuse: exp | 8 × 3, float64 | 565.0 | 520.0 | 1.09× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,080.1 | 5,560.1 | 1.09× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,500.0 | 1,370.0 | 1.09× faster |
| power | 3 elements | 459.2 | 418.0 | 1.10× faster |
| fmax | 1,024 elements | 967.5 | 880.5 | 1.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| fmin | 1,024 elements | 978.0 | 887.5 | 1.10× faster |
| Output reuse: isinf | 512 × 3, float64 | 795.0 | 720.0 | 1.10× faster |
| Output reuse: power | 8 × 3, float64 | 1,040.0 | 940.0 | 1.11× faster |
| Array method: transpose | 3 elements | 319.5 | 288.0 | 1.11× faster |
| pow | 3 elements | 459.7 | 411.9 | 1.12× faster |
| left shift | 1,024 elements | 795.0 | 712.2 | 1.12× faster |
| Arguments: array copy | 8 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| bincount | 1,024 elements | 1,425.5 | 1,273.0 | 1.12× faster |
| random.uniform | 1,024 elements | 8,416.1 | 7,499.1 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 111,766.4 | 98,483.3 | 1.13× faster |
| Output reuse: log | 8 × 3, float64 | 560.0 | 490.0 | 1.14× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,410.0 | 1,230.0 | 1.15× faster |
| Output reuse: degrees | 8 × 3, float64 | 460.0 | 400.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,499.6 | 2,165.4 | 1.15× faster |
| interp | 1,024 elements | 6,431.6 | 5,571.1 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 468.4 | 405.6 | 1.15× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 950.0 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 89,632.7 | 77,308.0 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 326.0 | 279.0 | 1.17× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,690.1 | 4,005.1 | 1.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,900.0 | 3,300.0 | 1.18× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,520.1 | 1,280.0 | 1.19× faster |
| divmod | 1,024 elements | 9,734.1 | 8,144.2 | 1.20× faster |
| Output reuse: square | 512 × 3, float64 | 850.0 | 710.0 | 1.20× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 540.0 | 450.0 | 1.20× faster |
| mod | 1,024 elements | 7,625.5 | 6,348.2 | 1.20× faster |
| Output reuse: log2 | 8 × 3, float64 | 570.0 | 470.0 | 1.21× faster |
| Output reuse: arcsin | 8 × 3, float64 | 570.0 | 470.0 | 1.21× faster |
| remainder | 3 elements | 420.8 | 346.6 | 1.21× faster |
| arctan2 | 1,024 elements | 15,590.7 | 12,814.2 | 1.22× faster |
| Array method: reshape | 1,024 elements | 266.9 | 218.6 | 1.22× faster |
| remainder | 1,024 elements | 7,759.6 | 6,353.9 | 1.22× faster |
| Array method: tobytes | 3 elements | 171.5 | 140.3 | 1.22× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 241.0 | 197.0 | 1.22× faster |
| Array method: transpose | 1,024 elements | 317.0 | 258.0 | 1.23× faster |
| Output reuse: less | 512 × 3, float64 | 910.0 | 740.0 | 1.23× faster |
| Output reuse: greater equal | 512 × 3, float64 | 935.1 | 760.0 | 1.23× faster |
| log2 | 1,024 elements | 9,462.6 | 7,680.6 | 1.23× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 22,200.0 | 18,000.0 | 1.23× faster |
| Output reuse: greater | 512 × 3, float64 | 925.0 | 750.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| Arguments: astype copy | 512 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.5 | 3,400.0 | 1.24× faster |
| mod | 3 elements | 424.3 | 341.7 | 1.24× faster |
| around.decimals | 1,024 elements | 4,725.6 | 3,797.1 | 1.24× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,460.1 | 3,565.0 | 1.25× faster |
| square | 3 elements | 439.5 | 351.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,760.0 | 1,405.0 | 1.25× faster |
| Output reuse: not equal | 512 × 3, float64 | 940.0 | 750.0 | 1.25× faster |
| round | 1,024 elements | 1,893.2 | 1,505.6 | 1.26× faster |
| Output reuse: log10 | 8 × 3, float64 | 630.0 | 500.0 | 1.26× faster |
| greater | 1,024 elements | 606.8 | 481.3 | 1.26× faster |
| Output reuse: arctan | 8 × 3, float64 | 580.0 | 460.0 | 1.26× faster |
| round.decimals | 1,024 elements | 4,841.1 | 3,838.5 | 1.26× faster |
| Arguments: bincount weights | 512 elements | 1,100.0 | 870.0 | 1.26× faster |
| Output reuse: equal | 512 × 3, float64 | 950.0 | 750.0 | 1.27× faster |
| Output reuse: isnan | 512 × 3, float64 | 750.0 | 590.0 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,200.0 | 3,300.0 | 1.27× faster |
| Output reuse: expm1 | 8 × 3, float64 | 560.0 | 440.0 | 1.27× faster |
| Output reuse: floor divide | 8 × 3, float64 | 855.0 | 670.0 | 1.28× faster |
| floor divide | 1,024 elements | 8,546.8 | 6,690.0 | 1.28× faster |
| Output reuse: less equal | 512 × 3, float64 | 960.0 | 750.0 | 1.28× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,614.8 | 15,198.2 | 1.29× faster |
| Output reuse: trunc | 8 × 3, float64 | 460.0 | 355.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| less | 1,024 elements | 596.1 | 455.9 | 1.31× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,300.0 | 1.31× faster |
| trunc | 3 elements | 499.5 | 381.0 | 1.31× faster |
| Output reuse: log10 | 512 × 3, float64 | 12,075.2 | 9,210.1 | 1.31× faster |
| less equal | 1,024 elements | 595.3 | 453.4 | 1.31× faster |
| arccos | 1,024 elements | 6,684.4 | 5,065.0 | 1.32× faster |
| Output reuse: signbit | 512 × 3, float64 | 700.0 | 530.0 | 1.32× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 23,700.0 | 17,900.0 | 1.32× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,000.0 | 755.0 | 1.32× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,540.0 | 1,160.0 | 1.33× faster |
| unique | 1,024 elements | 12,574.2 | 9,468.4 | 1.33× faster |
| multiply | 1,024 elements | 697.1 | 524.1 | 1.33× faster |
| Array method: ravel | 1,024 elements | 191.0 | 143.2 | 1.33× faster |
| Array method: ravel | 3 elements | 190.8 | 143.0 | 1.33× faster |
| logical and | 1,024 elements | 1,615.4 | 1,210.4 | 1.33× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 2,911.6 | 2,174.2 | 1.34× faster |
| floor divide | 3 elements | 424.4 | 316.8 | 1.34× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,515.1 | 9,300.1 | 1.35× faster |
| not equal | 1,024 elements | 617.4 | 457.1 | 1.35× faster |
| around | 1,024 elements | 2,054.0 | 1,518.0 | 1.35× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 570.0 | 420.0 | 1.36× faster |
| Output reuse: square | 8 × 3, float64 | 480.0 | 350.0 | 1.37× faster |
| Output reuse: sign | 512 × 3, float64 | 1,690.0 | 1,230.1 | 1.37× faster |
| arctan | 3 elements | 467.5 | 339.0 | 1.38× faster |
| equal | 1,024 elements | 620.6 | 449.2 | 1.38× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,400.0 | 5,350.0 | 1.38× faster |
| Output reuse: remainder | 8 × 3, float64 | 830.0 | 600.0 | 1.38× faster |
| logical xor | 1,024 elements | 1,602.9 | 1,158.5 | 1.38× faster |
| Array method: reshape | 3 elements | 266.6 | 191.6 | 1.39× faster |
| fromiter | 1,024 elements | 21,284.3 | 15,266.7 | 1.39× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,319.3 | 14,480.2 | 1.40× faster |
| isnan | 1,024 elements | 674.0 | 478.5 | 1.41× faster |
| squeeze | 1 × 3 | 393.5 | 278.5 | 1.41× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,090.0 | 770.0 | 1.42× faster |
| sqrt | 1,024 elements | 1,105.5 | 778.9 | 1.42× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,980.2 | 9,110.1 | 1.42× faster |
| nvarray | 3 elements | 204.3 | 143.3 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,050.0 | 1.43× faster |
| Arguments: astype dtype | 8 × 3, float64 | 400.0 | 280.0 | 1.43× faster |
| Arguments: fromiter count | 512 Python integers | 10,730.2 | 7,465.1 | 1.44× faster |
| Output reuse: divide | 512 × 3, float64 | 1,535.0 | 1,060.0 | 1.45× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| greater equal | 1,024 elements | 648.2 | 445.5 | 1.45× faster |
| flip | 3 elements | 607.0 | 417.0 | 1.46× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,620.0 | 1,110.0 | 1.46× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,300.5 | 5,000.0 | 1.46× faster |
| float64 | scalar 1,024 | 219.5 | 150.0 | 1.46× faster |
| zeros | 3 elements | 219.0 | 149.6 | 1.46× faster |
| float64 | scalar 3 | 219.5 | 149.5 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,650.5 | 1.47× faster |
| empty | 3 elements | 203.2 | 138.0 | 1.47× faster |
| Output reuse: logical not | 8 × 3, float64 | 480.0 | 325.0 | 1.48× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 2,900.0 | 1.48× faster |
| empty | 1,024 elements | 236.9 | 159.7 | 1.48× faster |
| concatenate | 1,024 elements | 1,160.0 | 780.0 | 1.49× faster |
| random.seed | seed value | 1,695.5 | 1,135.0 | 1.49× faster |
| integer minimum | 1,024 elements, int64 | 830.8 | 555.3 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| Output reuse: radians | 8 × 3, float64 | 480.0 | 320.0 | 1.50× faster |
| integer maximum | 1,024 elements, int64 | 867.9 | 577.5 | 1.50× faster |
| sign | 1,024 elements | 1,209.4 | 802.9 | 1.51× faster |
| subtract | 1,024 elements | 785.4 | 515.8 | 1.52× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,160.0 | 760.0 | 1.53× faster |
| degrees | 3 elements | 363.1 | 237.8 | 1.53× faster |
| signbit | 1,024 elements | 663.5 | 434.0 | 1.53× faster |
| Output reuse: invert | 512 × 3, int64 | 780.0 | 510.0 | 1.53× faster |
| iterable | 3 elements | 202.0 | 132.0 | 1.53× faster |
| Output reuse: sinh | 8 × 3, float64 | 720.0 | 470.0 | 1.53× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,180.0 | 770.0 | 1.53× faster |
| where(condition): 1d | 8 elements | 460.0 | 300.0 | 1.53× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,460.0 | 950.0 | 1.54× faster |
| Array method: prod | 1,024 elements | 1,942.5 | 1,262.5 | 1.54× faster |
| sinh | 1,024 elements | 13,872.2 | 9,012.6 | 1.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 3,700.0 | 1.54× faster |
| rad2deg | 3 elements | 402.5 | 261.1 | 1.54× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| flip | 1,024 elements | 646.5 | 417.0 | 1.55× faster |
| concatenate | 3 elements | 695.5 | 447.5 | 1.55× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| integer operator.multiply | 1,024 elements, int64 | 821.4 | 527.9 | 1.56× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,430.0 | 1,560.0 | 1.56× faster |
| atleast 1d | 3 elements | 381.0 | 244.5 | 1.56× faster |
| atleast 1d | 1,024 elements | 379.5 | 243.5 | 1.56× faster |
| iterable | 1,024 elements | 203.5 | 130.5 | 1.56× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 780.0 | 500.0 | 1.56× faster |
| Array method: astype | 1,024 elements | 902.7 | 578.0 | 1.56× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,750.0 | 1,120.1 | 1.56× faster |
| add | 1,024 elements | 830.1 | 530.4 | 1.57× faster |
| integer multiply | 1,024 elements, int64 | 833.2 | 530.0 | 1.57× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,760.0 | 1.58× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,870.1 | 2,450.0 | 1.58× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,400.0 | 14,800.0 | 1.58× faster |
| take | 1,024 elements | 2,388.5 | 1,509.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| hypot | 1,024 elements | 10,306.0 | 6,506.5 | 1.58× faster |
| square | 1,024 elements | 790.0 | 498.5 | 1.58× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 60,565.8 | 38,200.5 | 1.59× faster |
| maximum | 1,024 elements | 740.3 | 466.6 | 1.59× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,175.1 | 740.0 | 1.59× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 780.0 | 490.0 | 1.59× faster |
| sqrt out | 512 elements | 860.0 | 540.0 | 1.59× faster |
| zeros | 1,024 elements | 391.6 | 245.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| Output reuse: abs | 512 × 3, float64 | 880.0 | 550.0 | 1.60× faster |
| Output reuse: negative | 512 × 3, float64 | 880.0 | 550.0 | 1.60× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,200.0 | 750.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 3,600.0 | 1.61× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 2,600.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,200.0 | 6,300.0 | 1.62× faster |
| array | 3 elements | 358.1 | 220.9 | 1.62× faster |
| minimum | 1,024 elements | 750.6 | 462.5 | 1.62× faster |
| Output reuse: add | 8 × 3, float64 | 690.0 | 425.0 | 1.62× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 780.0 | 480.0 | 1.62× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,195.1 | 2,580.1 | 1.63× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 23,500.0 | 14,450.5 | 1.63× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,530.0 | 940.0 | 1.63× faster |
| Array method: copy | 3 elements | 288.1 | 177.0 | 1.63× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,235.2 | 7,495.1 | 1.63× faster |
| Arguments: take clip | 512 × 3, float64 | 2,940.1 | 1,800.0 | 1.63× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| integer absolute | 1,024 elements, int64 | 615.8 | 375.9 | 1.64× faster |
| Array method: flatten | 3 elements | 288.9 | 176.3 | 1.64× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 1,000.0 | 1.65× faster |
| copysign | 3 elements | 473.5 | 286.5 | 1.65× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,025.0 | 620.0 | 1.65× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,310.0 | 790.0 | 1.66× faster |
| Output reuse: isfinite | 512 × 3, float64 | 815.0 | 490.0 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| Array method: max | 1,024 elements | 872.9 | 523.4 | 1.67× faster |
| radians | 3 elements | 361.0 | 216.4 | 1.67× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,200.0 | 14,500.0 | 1.67× faster |
| deg2rad | 3 elements | 364.2 | 217.1 | 1.68× faster |
| Output reuse: ceil | 8 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Arguments: fromiter count | 8 Python integers | 890.0 | 530.0 | 1.68× faster |
| Arguments: bincount weights | 8 elements | 605.0 | 360.0 | 1.68× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,850.0 | 1,100.0 | 1.68× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,850.0 | 1,100.0 | 1.68× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 950.0 | 1.68× faster |
| Output reuse: concatenate | 8 × 3, float64 | 910.0 | 540.0 | 1.69× faster |
| Arguments: transpose axes | 8 × 3, float64 | 625.1 | 370.0 | 1.69× faster |
| Arguments: empty like shape | 8 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 65,260.8 | 38,395.5 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| operator.matmul | 1,024 elements | 873.5 | 512.5 | 1.70× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,650.0 | 3,900.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,400.5 | 1.71× faster |
| sin out | 8 elements | 470.0 | 275.0 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,450.0 | 2,600.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 350.0 | 1.71× faster |
| add | 3 elements | 400.3 | 232.9 | 1.72× faster |
| where(condition): 1d | 512 elements | 1,470.1 | 855.0 | 1.72× faster |
| Array method: min | 1,024 elements | 890.4 | 516.7 | 1.72× faster |
| subtract | 3 elements | 397.3 | 230.5 | 1.72× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.5 | 2,900.0 | 1.72× faster |
| multiply | 3 elements | 399.5 | 231.4 | 1.73× faster |
| repeat | 1,024 elements | 3,321.5 | 1,923.5 | 1.73× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,100.0 | 1.73× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,040.2 | 6,970.1 | 1.73× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,175.0 | 680.0 | 1.73× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,440.0 | 1,410.1 | 1.73× faster |
| Array protocol: unpickle | 1,024 int64 elements | 6,059.1 | 3,498.9 | 1.73× faster |
| Output reuse: arccos | 8 × 3, float64 | 600.0 | 345.0 | 1.74× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 24,001.0 | 13,800.0 | 1.74× faster |
| frombuffer.writable | 3 elements | 308.0 | 177.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,700.0 | 2,700.0 | 1.74× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,700.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,100.0 | 5,800.5 | 1.74× faster |
| frombuffer.writable | 1,024 elements | 293.5 | 168.5 | 1.74× faster |
| where(condition): 2d | 8 × 2 | 750.0 | 430.0 | 1.74× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| Output reuse: rint | 8 × 3, float64 | 420.0 | 240.0 | 1.75× faster |
| bitwise and | 1,024 elements | 737.6 | 420.0 | 1.76× faster |
| atleast 2d | 3 elements | 682.5 | 388.5 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,200.0 | 5,800.0 | 1.76× faster |
| fmin | 3 elements | 510.5 | 290.0 | 1.76× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,735.4 | 18,025.3 | 1.76× faster |
| integer abs | 1,024 elements, int64 | 661.9 | 374.8 | 1.77× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 394.7 | 223.4 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,950.0 | 2,800.0 | 1.77× faster |
| fabs | 3 elements | 435.5 | 246.0 | 1.77× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,000.0 | 2,250.0 | 1.78× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,060.9 | 38,825.5 | 1.78× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 67,570.9 | 37,980.4 | 1.78× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,050.5 | 3,400.0 | 1.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,100.0 | 2,300.0 | 1.78× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 950.0 | 1.79× faster |
| Arguments: transpose axes | 512 × 3, float64 | 680.0 | 380.0 | 1.79× faster |
| Output reuse: add | 512 × 3, float64 | 1,200.0 | 670.0 | 1.79× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 2,400.0 | 1.79× faster |
| expm1 | 3 elements | 463.5 | 258.5 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,400.0 | 5,800.0 | 1.79× faster |
| log | 3 elements | 441.0 | 245.5 | 1.80× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 788.8 | 438.5 | 1.80× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,500.0 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,190.0 | 660.0 | 1.80× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,010.0 | 560.0 | 1.80× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,150.0 | 2,300.0 | 1.80× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 24,000.5 | 13,300.0 | 1.80× faster |
| nvarray | 1,024 elements | 359.5 | 199.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,700.0 | 2,600.0 | 1.81× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 850.0 | 470.0 | 1.81× faster |
| var | 1,024 elements | 15,060.7 | 8,325.1 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,450.0 | 12,400.0 | 1.81× faster |
| Output reuse: divide | 8 × 3, float64 | 670.1 | 370.0 | 1.81× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,840.0 | 1,565.0 | 1.81× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,180.0 | 650.0 | 1.82× faster |
| divide | 3 elements | 398.1 | 219.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,220.0 | 670.0 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,100.0 | 2,800.0 | 1.82× faster |
| integer negative | 1,024 elements, int64 | 587.3 | 321.2 | 1.83× faster |
| integer operator.absolute | 1,024 elements, int64 | 707.4 | 385.9 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 900.0 | 1.83× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 2,400.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| true divide | 3 elements | 386.7 | 210.9 | 1.83× faster |
| bincount | 3 elements | 430.0 | 234.5 | 1.83× faster |
| log1p | 3 elements | 476.0 | 259.5 | 1.83× faster |
| isscalar | 1,024 elements | 910.5 | 495.0 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,400.5 | 12,700.0 | 1.84× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 590.0 | 320.0 | 1.84× faster |
| 2D vector subtraction | pre-existing rows | 427.7 | 231.7 | 1.85× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 600.0 | 325.0 | 1.85× faster |
| 3D vector subtraction | pre-existing rows | 433.6 | 234.2 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,300.0 | 3,400.0 | 1.85× faster |
| 2D vector component-wise multiplication | pre-existing rows | 437.5 | 235.7 | 1.86× faster |
| var | 3 elements | 12,748.7 | 6,864.6 | 1.86× faster |
| rint | 3 elements | 410.5 | 221.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,100.0 | 2,200.0 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,950.0 | 12,300.0 | 1.87× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 750.0 | 1.87× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,635.1 | 2,480.1 | 1.87× faster |
| Output reuse: cos | 8 × 3, float64 | 580.0 | 310.0 | 1.87× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: right shift | 8 × 3, int64 | 750.0 | 400.0 | 1.88× faster |
| logical xor | 3 elements | 407.1 | 216.8 | 1.88× faster |
| Array protocol: unpickle | 3 int64 elements | 5,260.4 | 2,800.7 | 1.88× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 31,201.0 | 16,600.5 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,500.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| isscalar | 3 elements | 928.5 | 493.5 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,400.0 | 3,400.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,601.0 | 5,100.0 | 1.88× faster |
| 3D vector component-wise multiplication | pre-existing rows | 437.5 | 232.2 | 1.88× faster |
| linalg.norm | 1,024 elements | 1,680.0 | 891.1 | 1.89× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: subtract | 8 × 3, float64 | 680.0 | 360.0 | 1.89× faster |
| Output reuse: multiply | 8 × 3, float64 | 680.0 | 360.0 | 1.89× faster |
| empty like | 3 elements | 345.5 | 182.5 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,900.0 | 12,600.0 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,100.5 | 12,700.0 | 1.90× faster |
| frombuffer | 3 elements | 372.0 | 196.0 | 1.90× faster |
| integer add | 1,024 elements, int64 | 742.7 | 390.9 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,000.0 | 1.90× faster |
| Output reuse: left shift | 8 × 3, int64 | 760.0 | 400.0 | 1.90× faster |
| bitwise or | 1,024 elements | 728.9 | 383.2 | 1.90× faster |
| Output reuse: sin | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| bitwise xor | 1,024 elements | 732.8 | 384.9 | 1.90× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 797.1 | 418.4 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,100.0 | 5,300.0 | 1.91× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,300.0 | 1.91× faster |
| Arguments: take clip | 8 × 3, float64 | 1,320.0 | 690.0 | 1.91× faster |
| Output reuse: sqrt | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| atleast 2d | 1,024 elements | 670.5 | 350.0 | 1.92× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,245.2 | 6,390.1 | 1.92× faster |
| frombuffer | 1,024 elements | 361.5 | 188.5 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,050.5 | 9,400.0 | 1.92× faster |
| Output reuse: tan | 8 × 3, float64 | 615.0 | 320.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 5,000.0 | 2,600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 5,100.0 | 2,650.0 | 1.92× faster |
| logical or | 3 elements | 418.9 | 217.6 | 1.93× faster |
| integer operator.negative | 1,024 elements, int64 | 634.8 | 328.9 | 1.93× faster |
| fromiter | 3 elements | 787.5 | 408.0 | 1.93× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,390.0 | 720.0 | 1.93× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 23,750.5 | 12,300.5 | 1.93× faster |
| Arguments: empty like shape | 512 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| fmax | 3 elements | 561.0 | 290.5 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,200.5 | 12,000.0 | 1.93× faster |
| Output reuse: vecdot | 8 × 3, float64 | 930.0 | 480.0 | 1.94× faster |
| Output reuse: invert | 8 × 3, int64 | 465.0 | 240.0 | 1.94× faster |
| arctan2 | 3 elements | 431.3 | 222.5 | 1.94× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,750.0 | 900.0 | 1.94× faster |
| matmul | 1,024 elements | 948.4 | 487.2 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,100.0 | 2,100.0 | 1.95× faster |
| Output reuse: signbit | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,550.5 | 10,500.0 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,700.0 | 2,400.0 | 1.96× faster |
| ndim | 1,024 elements | 312.5 | 159.5 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,900.0 | 2,500.0 | 1.96× faster |
| normalize | 1,024 elements | 3,307.6 | 1,686.9 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,400.0 | 10,400.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 2,700.5 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,700.0 | 1.96× faster |
| operator.xor | 1,024 elements | 815.8 | 414.2 | 1.97× faster |
| Output reuse: take | 8 × 3, float64 | 1,970.0 | 1,000.0 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,450.5 | 11,900.0 | 1.97× faster |
| log10 | 3 elements | 509.5 | 258.5 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,901.0 | 10,600.0 | 1.97× faster |
| Array method: astype | 3 elements | 389.7 | 196.9 | 1.98× faster |
| fmin.different | 3 elements | 443.5 | 224.0 | 1.98× faster |
| integer subtract | 1,024 elements, int64 | 759.2 | 383.2 | 1.98× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 32,901.0 | 16,600.0 | 1.98× faster |
| Array method: flatten | 1,024 elements | 487.9 | 245.9 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,250.0 | 12,200.0 | 1.99× faster |
| sinh | 3 elements | 518.0 | 259.5 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 1,900.5 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 2,800.5 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 2,400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,000.0 | 3,000.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 700.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 480.0 | 240.0 | 2.00× faster |
| 2D vector addition | pre-existing rows | 455.3 | 227.6 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.5 | 500.0 | 2.00× faster |
| sin | 3 elements | 375.2 | 186.9 | 2.01× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,470.0 | 730.0 | 2.01× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,320.1 | 655.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,800.0 | 9,800.0 | 2.02× faster |
| 3D vector addition | pre-existing rows | 466.8 | 230.8 | 2.02× faster |
| diagonal | 1 × 3 | 1,036.0 | 510.5 | 2.03× faster |
| exp | 3 elements | 505.5 | 249.0 | 2.03× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,598.4 | 4,233.4 | 2.03× faster |
| integer mod | 3 elements, int64 | 424.4 | 208.9 | 2.03× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,000.0 | 11,800.0 | 2.03× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,950.5 | 9,800.0 | 2.04× faster |
| argmax | 1,024 elements | 1,543.5 | 758.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,700.0 | 2.04× faster |
| integer operator.subtract | 1,024 elements, int64 | 782.4 | 383.8 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 5,100.0 | 2,500.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,000.0 | 4,900.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,800.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 2,300.0 | 2.04× faster |
| Output reuse: negative | 8 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| Output reuse: isinf | 8 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| cos | 3 elements | 370.6 | 181.2 | 2.05× faster |
| sqrt out | 8 elements | 450.0 | 220.0 | 2.05× faster |
| integer remainder | 3 elements, int64 | 426.7 | 208.6 | 2.05× faster |
| ndim | 3 elements | 327.5 | 160.0 | 2.05× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 32,895.4 | 16,065.2 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,200.0 | 2,050.0 | 2.05× faster |
| in-place mod | 1,024 elements | 8,400.0 | 4,100.0 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,050.0 | 1,000.0 | 2.05× faster |
| bitwise invert | 1,024 elements | 586.0 | 285.8 | 2.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,101.0 | 2,000.0 | 2.05× faster |
| size | 3 elements | 357.0 | 174.0 | 2.05× faster |
| integer power | 3 elements, int64 | 401.8 | 195.8 | 2.05× faster |
| integer pow | 3 elements, int64 | 400.6 | 195.1 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,450.0 | 2,650.0 | 2.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,700.5 | 5,200.5 | 2.06× faster |
| where(condition): 2d | 512 × 2 | 5,320.0 | 2,585.0 | 2.06× faster |
| size | 1,024 elements | 357.5 | 173.5 | 2.06× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 33,965.5 | 16,470.2 | 2.06× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,870.0 | 1,390.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,750.0 | 2,300.0 | 2.07× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,348.5 | 652.5 | 2.07× faster |
| signbit | 3 elements | 447.5 | 216.5 | 2.07× faster |
| arcsinh | 3 elements | 516.0 | 249.5 | 2.07× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| arcsin | 3 elements | 522.0 | 252.0 | 2.07× faster |
| arange | 3 elements | 449.3 | 216.7 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 2,700.0 | 2.07× faster |
| squeeze | 1 × 16 × 64 | 398.5 | 192.0 | 2.08× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,250.0 | 11,200.0 | 2.08× faster |
| logical or | 1,024 elements | 1,632.4 | 784.6 | 2.08× faster |
| Output reuse: stack | 512 × 3, float64 | 7,725.1 | 3,710.1 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 2,400.0 | 2.08× faster |
| arccos | 3 elements | 364.9 | 175.1 | 2.08× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 2,300.0 | 2.09× faster |
| Output reuse: abs | 8 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| Output reuse: fabs | 8 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| dot | 1,024 elements | 727.0 | 348.3 | 2.09× faster |
| integer operator.add | 1,024 elements, int64 | 803.5 | 384.4 | 2.09× faster |
| integer mod | 1,024 elements, int64 | 7,877.7 | 3,764.8 | 2.09× faster |
| right shift | 3 elements | 391.2 | 186.8 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,301.0 | 9,200.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,200.0 | 2,000.0 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,470.0 | 700.0 | 2.10× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.5 | 2,000.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,200.0 | 2,950.0 | 2.10× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,610.0 | 1,240.0 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,000.0 | 9,500.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,900.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 2,000.0 | 950.0 | 2.11× faster |
| operator.divmod | 3 elements | 1,052.4 | 499.0 | 2.11× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,700.0 | 2,700.0 | 2.11× faster |
| bitwise and | 3 elements | 401.2 | 190.0 | 2.11× faster |
| Output reuse: positive | 8 × 3, float64 | 465.0 | 220.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,000.0 | 5,200.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.5 | 2,600.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 850.0 | 2.12× faster |
| 3D vector component-wise division | pre-existing rows | 428.8 | 202.1 | 2.12× faster |
| 2D vector component-wise division | pre-existing rows | 421.9 | 198.8 | 2.12× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| integer less | 3 elements, int64 | 406.1 | 191.1 | 2.13× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 619.5 | 291.0 | 2.13× faster |
| left shift | 3 elements | 407.3 | 191.3 | 2.13× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 750.0 | 2.13× faster |
| hypot | 3 elements | 412.9 | 193.5 | 2.13× faster |
| empty like | 1,024 elements | 374.5 | 175.5 | 2.13× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,400.0 | 11,900.0 | 2.13× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 19,000.0 | 8,900.5 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,550.5 | 2,600.0 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,950.5 | 1,850.5 | 2.13× faster |
| Array method: copy | 1,024 elements | 515.5 | 241.4 | 2.14× faster |
| absolute | 1,024 elements | 693.7 | 324.8 | 2.14× faster |
| integer greater equal | 3 elements, int64 | 407.7 | 190.8 | 2.14× faster |
| integer remainder | 1,024 elements, int64 | 7,974.1 | 3,729.7 | 2.14× faster |
| integer less equal | 3 elements, int64 | 409.0 | 191.3 | 2.14× faster |
| equal | 3 elements | 404.2 | 188.7 | 2.14× faster |
| integer greater | 3 elements, int64 | 408.1 | 190.5 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,500.0 | 700.0 | 2.14× faster |
| sin out | 512 elements | 3,390.1 | 1,580.0 | 2.15× faster |
| integer true divide | 1,024 elements, int64 | 2,458.0 | 1,144.9 | 2.15× faster |
| integer divide | 1,024 elements, int64 | 2,463.9 | 1,147.0 | 2.15× faster |
| minimum | 3 elements | 415.9 | 193.6 | 2.15× faster |
| Output reuse: cos | 512 × 3, float64 | 8,690.1 | 4,040.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,650.5 | 4,950.5 | 2.15× faster |
| maximum | 3 elements | 414.5 | 192.6 | 2.15× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,063.4 | 3,744.9 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| isnan | 3 elements | 467.0 | 216.5 | 2.16× faster |
| integer floor divide | 3 elements, int64 | 429.4 | 199.0 | 2.16× faster |
| tan | 3 elements | 400.5 | 185.6 | 2.16× faster |
| integer equal | 3 elements, int64 | 409.4 | 189.4 | 2.16× faster |
| invert | 1,024 elements | 683.9 | 315.4 | 2.17× faster |
| arange | 1,024 elements | 747.2 | 344.3 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 2,350.0 | 2.17× faster |
| floor | 3 elements | 397.0 | 182.8 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,300.0 | 2,900.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 2,900.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,000.5 | 9,200.5 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,300.0 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.5 | 2,300.0 | 2.17× faster |
| diagonal | 32 × 32 | 1,016.5 | 467.5 | 2.17× faster |
| isfinite | 3 elements | 465.0 | 213.5 | 2.18× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,590.0 | 730.0 | 2.18× faster |
| less | 3 elements | 410.5 | 188.4 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| Output reuse: isnan | 8 × 3, float64 | 470.0 | 215.0 | 2.19× faster |
| integer add | 3 elements, int64 | 407.4 | 186.3 | 2.19× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,405.0 | 2,470.0 | 2.19× faster |
| invert | 3 elements | 388.7 | 177.6 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 2,100.0 | 2.19× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,501.0 | 8,900.0 | 2.19× faster |
| integer multiply | 3 elements, int64 | 405.9 | 185.2 | 2.19× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 35,940.5 | 16,375.2 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,100.5 | 8,700.0 | 2.20× faster |
| bitwise not | 1,024 elements | 633.7 | 288.6 | 2.20× faster |
| ceil | 3 elements | 394.1 | 179.4 | 2.20× faster |
| isinf | 3 elements | 472.5 | 215.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,500.0 | 2,500.0 | 2.20× faster |
| bitwise not | 3 elements | 360.3 | 163.5 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,500.0 | 9,300.0 | 2.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,600.0 | 4,800.0 | 2.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,900.0 | 2.21× faster |
| column stack | 1,024 elements | 3,306.5 | 1,495.5 | 2.21× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,230.0 | 1,460.0 | 2.21× faster |
| not equal | 3 elements | 412.8 | 186.1 | 2.22× faster |
| Output reuse: clip | 512 × 3, float64 | 3,410.0 | 1,535.1 | 2.22× faster |
| cumprod | 1,024 elements | 6,926.7 | 3,117.6 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 900.0 | 2.22× faster |
| random.randint | 1,024 elements | 14,018.7 | 6,299.6 | 2.23× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,600.5 | 11,500.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 2,200.0 | 2.23× faster |
| bitwise invert | 3 elements | 361.0 | 162.0 | 2.23× faster |
| integer power | 1,024 elements, int64 | 2,062.3 | 925.3 | 2.23× faster |
| Output reuse: sinh | 512 × 3, float64 | 18,750.3 | 8,400.1 | 2.23× faster |
| bitwise xor | 3 elements | 413.2 | 184.7 | 2.24× faster |
| Array protocol: pickle | 3 int64 elements | 8,095.9 | 3,618.7 | 2.24× faster |
| sign | 3 elements | 379.5 | 169.4 | 2.24× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 18,500.0 | 8,250.5 | 2.24× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,400.0 | 3,300.0 | 2.24× faster |
| greater | 3 elements | 429.7 | 191.5 | 2.24× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 920.0 | 410.0 | 2.24× faster |
| integer positive | 3 elements, int64 | 362.1 | 161.2 | 2.25× faster |
| integer pow | 1,024 elements, int64 | 2,056.0 | 914.6 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 4,050.0 | 1,800.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| logical and | 3 elements | 422.1 | 187.6 | 2.25× faster |
| Arguments: tobytes order | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| integer abs | 3 elements, int64 | 357.4 | 158.7 | 2.25× faster |
| copy | 3 elements | 613.0 | 272.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,401.0 | 11,700.0 | 2.26× faster |
| integer divmod | 3 elements, int64 | 1,011.4 | 448.1 | 2.26× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,581.2 | 1,142.7 | 2.26× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,515.0 | 2,440.0 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,200.0 | 2,300.0 | 2.26× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 2,300.0 | 2.26× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 2,300.0 | 2.26× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,710.0 | 2,080.0 | 2.26× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 750.5 | 2.27× faster |
| interp.periodic | 1,024 elements | 38,450.0 | 16,968.2 | 2.27× faster |
| Output reuse: sin | 512 × 3, float64 | 9,250.2 | 4,080.0 | 2.27× faster |
| nonzero | 1,024 elements | 3,411.5 | 1,504.0 | 2.27× faster |
| integer subtract | 3 elements, int64 | 416.6 | 183.6 | 2.27× faster |
| logical not | 3 elements | 413.7 | 182.1 | 2.27× faster |
| bitwise or | 3 elements | 415.1 | 182.7 | 2.27× faster |
| integer negative | 3 elements, int64 | 384.3 | 169.1 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| integer absolute | 3 elements, int64 | 359.5 | 158.1 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,300.0 | 11,100.0 | 2.28× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,150.0 | 500.0 | 2.30× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,300.0 | 1,000.0 | 2.30× faster |
| integer minimum | 3 elements, int64 | 410.8 | 178.6 | 2.30× faster |
| integer not equal | 3 elements, int64 | 434.4 | 188.6 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,300.0 | 2,300.0 | 2.30× faster |
| integer operator.power | 1,024 elements, int64 | 2,114.6 | 917.2 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 4,150.0 | 1,800.0 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,900.0 | 2.32× faster |
| log2 | 3 elements | 1,034.0 | 446.0 | 2.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,200.0 | 10,000.0 | 2.32× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,950.5 | 1,700.0 | 2.32× faster |
| Array method: all | 1,024 elements | 1,709.8 | 734.7 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,050.0 | 450.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,300.0 | 10,400.0 | 2.34× faster |
| greater equal | 3 elements | 456.9 | 195.5 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,400.5 | 11,700.5 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,450.0 | 1,900.0 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,150.5 | 10,300.0 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,400.0 | 8,700.0 | 2.34× faster |
| Output reuse: fmax | 8 × 3, float64 | 680.0 | 290.0 | 2.34× faster |
| Output reuse: tan | 512 × 3, float64 | 11,780.2 | 5,020.1 | 2.35× faster |
| integer operator.power | 3 elements, int64 | 455.5 | 194.1 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 2,300.5 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 2,300.0 | 2.35× faster |
| integer operator.invert | 1,024 elements, int64 | 683.5 | 291.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 2,000.0 | 2.35× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,450.0 | 10,400.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 28,000.5 | 11,900.5 | 2.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,900.5 | 2,500.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.0 | 1,800.0 | 2.36× faster |
| sqrt | 3 elements | 361.3 | 153.0 | 2.36× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,700.0 | 4,100.0 | 2.37× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 710.0 | 300.0 | 2.37× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,300.0 | 970.0 | 2.37× faster |
| less equal | 3 elements | 440.8 | 185.8 | 2.37× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,200.5 | 10,200.0 | 2.37× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,350.0 | 990.0 | 2.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,050.5 | 9,700.0 | 2.38× faster |
| 2D vector absolute value | pre-existing rows | 378.5 | 159.2 | 2.38× faster |
| Output reuse: fmin | 8 × 3, float64 | 690.0 | 290.0 | 2.38× faster |
| absolute | 3 elements | 382.6 | 160.6 | 2.38× faster |
| array split | 1,024 elements | 10,472.1 | 4,392.1 | 2.38× faster |
| 3D vector absolute value | pre-existing rows | 378.8 | 158.7 | 2.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| Output reuse: hypot | 8 × 3, float64 | 860.0 | 360.0 | 2.39× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,501.0 | 2,300.0 | 2.39× faster |
| inner | 1,024 elements | 977.0 | 408.0 | 2.39× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,630.0 | 680.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,500.0 | 2.40× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 750.0 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 750.0 | 2.40× faster |
| in-place floor divide | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| where | 1,024 elements | 1,888.6 | 784.9 | 2.41× faster |
| integer operator.bitwise and | 3 elements, int64 | 475.1 | 197.4 | 2.41× faster |
| abs | 1,024 elements | 710.9 | 295.1 | 2.41× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 675.1 | 280.0 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| integer operator.less equal | 3 elements, int64 | 476.5 | 197.1 | 2.42× faster |
| abs | 3 elements | 393.4 | 162.7 | 2.42× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,500.0 | 3,100.0 | 2.42× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,500.0 | 9,701.0 | 2.42× faster |
| squared length | 1,024 elements | 837.6 | 345.2 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,700.5 | 700.0 | 2.43× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,200.0 | 7,900.0 | 2.43× faster |
| result type | 1,024 elements | 265.0 | 109.0 | 2.43× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,600.5 | 9,700.5 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.5 | 2,300.0 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,950.0 | 800.0 | 2.44× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,800.0 | 3,200.0 | 2.44× faster |
| result type | 3 elements | 264.1 | 108.1 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| in-place mod | 3 elements | 1,100.0 | 450.0 | 2.44× faster |
| transpose | 1 × 3 | 570.0 | 233.0 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,800.0 | 4,000.0 | 2.45× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,900.0 | 2,000.0 | 2.45× faster |
| 3D vector unary plus | pre-existing rows | 398.1 | 162.4 | 2.45× faster |
| integer operator.not equal | 3 elements, int64 | 462.4 | 188.6 | 2.45× faster |
| 2D vector unary plus | pre-existing rows | 397.7 | 162.1 | 2.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,100.0 | 3,300.0 | 2.45× faster |
| squared distance | 1,024 elements | 2,039.8 | 830.1 | 2.46× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,600.0 | 650.0 | 2.46× faster |
| divmod | 3 elements | 967.3 | 392.9 | 2.46× faster |
| copy | 1,024 elements | 937.5 | 380.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,400.0 | 3,400.0 | 2.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 4,200.0 | 1,700.0 | 2.47× faster |
| integer operator.remainder | 3 elements, int64 | 475.0 | 191.8 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,700.0 | 2,300.0 | 2.48× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 645.0 | 260.0 | 2.48× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 720.0 | 290.0 | 2.48× faster |
| negative | 1,024 elements | 885.7 | 356.7 | 2.48× faster |
| Output reuse: round | 8 × 3, float64 | 1,380.0 | 555.1 | 2.49× faster |
| operator.right shift | 3 elements | 461.7 | 185.2 | 2.49× faster |
| operator.left shift | 3 elements | 455.1 | 182.4 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 800.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place right shift | 1,024 elements | 1,500.0 | 600.0 | 2.50× faster |
| Output reuse: take | 512 × 3, float64 | 4,075.0 | 1,630.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,750.5 | 700.0 | 2.50× faster |
| copysign | 1,024 elements | 1,452.0 | 580.0 | 2.50× faster |
| integer operator.bitwise or | 3 elements, int64 | 465.6 | 185.5 | 2.51× faster |
| column stack | 3 elements | 2,077.5 | 826.5 | 2.51× faster |
| integer operator.equal | 3 elements, int64 | 474.2 | 188.4 | 2.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 13,100.0 | 5,200.0 | 2.52× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,735.0 | 1,085.0 | 2.52× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 2,300.0 | 2.52× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 2,250.0 | 2.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,500.0 | 2.53× faster |
| positive | 3 elements | 453.6 | 178.6 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,850.0 | 2,300.0 | 2.54× faster |
| shape | 1,024 elements | 333.5 | 131.0 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,000.5 | 2.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,100.0 | 2,000.5 | 2.55× faster |
| integer divmod | 1,024 elements, int64 | 9,540.6 | 3,739.9 | 2.55× faster |
| integer operator.less | 3 elements, int64 | 476.2 | 186.5 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,800.0 | 2.56× faster |
| bool | scalar 1,024 | 340.5 | 133.0 | 2.56× faster |
| shape | 3 elements | 335.5 | 131.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,601.0 | 9,600.0 | 2.56× faster |
| integer operator.greater equal | 3 elements, int64 | 478.4 | 186.3 | 2.57× faster |
| integer maximum | 3 elements, int64 | 413.0 | 160.5 | 2.57× faster |
| integer operator.greater | 3 elements, int64 | 481.0 | 186.7 | 2.58× faster |
| Output reuse: equal | 8 × 3, float64 | 670.0 | 260.0 | 2.58× faster |
| Output reuse: not equal | 8 × 3, float64 | 670.0 | 260.0 | 2.58× faster |
| Output reuse: less equal | 8 × 3, float64 | 670.0 | 260.0 | 2.58× faster |
| Output reuse: less | 8 × 3, float64 | 670.1 | 260.0 | 2.58× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,070.0 | 415.0 | 2.58× faster |
| Output reuse: maximum | 8 × 3, float64 | 710.0 | 275.1 | 2.58× faster |
| operator.divmod | 1,024 elements | 9,622.0 | 3,722.6 | 2.58× faster |
| bool | scalar 3 | 341.5 | 132.0 | 2.59× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,400.0 | 1,700.0 | 2.59× faster |
| integer operator.multiply | 3 elements, int64 | 463.4 | 179.0 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,700.0 | 2,200.0 | 2.59× faster |
| prod | 1,024 elements | 3,146.5 | 1,213.0 | 2.59× faster |
| Output reuse: greater | 8 × 3, float64 | 675.0 | 260.0 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 2,500.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 2,500.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 2,500.0 | 2.60× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,000.0 | 2,300.0 | 2.61× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 6,000.0 | 2,300.0 | 2.61× faster |
| Output reuse: greater equal | 8 × 3, float64 | 680.0 | 260.0 | 2.62× faster |
| integer operator.positive | 3 elements, int64 | 425.1 | 162.5 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,550.5 | 2,500.0 | 2.62× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,280.0 | 870.0 | 2.62× faster |
| integer operator.absolute | 3 elements, int64 | 425.4 | 162.1 | 2.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 2,100.0 | 800.0 | 2.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| operator.floordiv | 3 elements | 619.3 | 235.8 | 2.63× faster |
| operator.xor | 3 elements | 516.4 | 196.4 | 2.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,700.0 | 7,100.0 | 2.63× faster |
| integer operator.negative | 3 elements, int64 | 427.2 | 162.1 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,800.5 | 2,200.0 | 2.64× faster |
| arcsinh | 1,024 elements | 19,927.8 | 7,539.1 | 2.64× faster |
| nonzero | 3 elements | 774.5 | 292.5 | 2.65× faster |
| integer operator.invert | 3 elements, int64 | 432.6 | 163.3 | 2.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| Array method: prod | 3 elements | 779.0 | 293.5 | 2.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 4,250.0 | 1,600.0 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 2,000.0 | 750.5 | 2.66× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,650.5 | 2.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| Output reuse: minimum | 8 × 3, float64 | 720.0 | 270.0 | 2.67× faster |
| negative | 3 elements | 475.3 | 177.6 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,300.0 | 3,100.0 | 2.68× faster |
| Output reuse: copysign | 8 × 3, float64 | 670.0 | 250.0 | 2.68× faster |
| integer operator.add | 3 elements, int64 | 476.2 | 177.6 | 2.68× faster |
| integer operator.subtract | 3 elements, int64 | 475.0 | 177.1 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.5 | 1,450.0 | 2.69× faster |
| flatnonzero | 1,024 elements | 4,333.6 | 1,608.5 | 2.69× faster |
| Array method: sum | 1,024 elements | 924.9 | 342.9 | 2.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,100.0 | 3,000.0 | 2.70× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,550.5 | 7,600.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,900.5 | 9,200.0 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,300.0 | 7,500.0 | 2.71× faster |
| sin | 1,024 elements | 6,460.7 | 2,386.2 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,850.5 | 4,000.0 | 2.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,400.0 | 2.71× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,850.1 | 1,050.0 | 2.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,700.5 | 2,100.0 | 2.71× faster |
| Arguments: interp period | 512 elements | 18,055.2 | 6,650.0 | 2.72× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,100.5 | 2,600.5 | 2.73× faster |
| integer floor divide | 1,024 elements, int64 | 8,055.7 | 2,949.3 | 2.73× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 2,050.5 | 750.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,750.0 | 2,100.0 | 2.74× faster |
| split | 1,024 elements | 12,882.7 | 4,704.1 | 2.74× faster |
| random.rand | 3 elements | 760.0 | 277.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,800.5 | 9,400.0 | 2.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,850.0 | 1,400.0 | 2.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,650.0 | 600.0 | 2.75× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,090.0 | 760.0 | 2.75× faster |
| vstack | 1,024 elements | 3,102.0 | 1,128.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,850.0 | 2.76× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 2,100.0 | 2.76× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 45,601.0 | 16,500.0 | 2.76× faster |
| operator.floordiv | 1,024 elements | 8,938.2 | 3,231.8 | 2.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 2,600.0 | 2.77× faster |
| 3D vector negation | pre-existing rows | 431.1 | 155.6 | 2.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 5,000.0 | 1,800.0 | 2.78× faster |
| nanmin | 1,024 elements, finite/NaN | 4,227.1 | 1,521.5 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,701.0 | 9,600.0 | 2.78× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,450.5 | 1,600.0 | 2.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,200.0 | 3,300.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,600.0 | 8,800.0 | 2.80× faster |
| Array method: min | 3 elements | 641.8 | 229.0 | 2.80× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,020.1 | 720.0 | 2.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,050.5 | 1,800.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,950.0 | 9,600.0 | 2.81× faster |
| transpose | 16 × 64 | 570.0 | 203.0 | 2.81× faster |
| nanmax | 1,024 elements, finite/NaN | 4,279.1 | 1,523.5 | 2.81× faster |
| Array method: max | 3 elements | 640.9 | 228.1 | 2.81× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 29,390.4 | 10,455.1 | 2.81× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,250.0 | 4,000.0 | 2.81× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,940.1 | 1,400.1 | 2.81× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 2,200.5 | 2.82× faster |
| 2D vector negation | pre-existing rows | 433.9 | 153.9 | 2.82× faster |
| unravel index | 3 elements | 935.5 | 330.5 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,200.0 | 3,250.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,201.0 | 8,900.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.5 | 1,550.0 | 2.84× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,600.5 | 6,900.0 | 2.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 950.0 | 2.84× faster |
| Output reuse: positive | 512 × 3, float64 | 1,110.0 | 390.0 | 2.85× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 47,001.0 | 16,500.0 | 2.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.5 | 1,400.0 | 2.86× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,920.0 | 1,370.1 | 2.86× faster |
| integer divide | 3 elements, int64 | 921.8 | 321.3 | 2.87× faster |
| integer true divide | 3 elements, int64 | 920.6 | 320.6 | 2.87× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 800.0 | 2.88× faster |
| cos | 1,024 elements | 6,687.8 | 2,324.9 | 2.88× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,800.0 | 2.89× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 474.5 | 164.0 | 2.89× faster |
| array split | 3 elements | 10,161.6 | 3,509.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 28,301.0 | 9,750.5 | 2.90× faster |
| tan | 1,024 elements | 8,421.8 | 2,901.5 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| diag | 3 elements | 1,423.0 | 488.5 | 2.91× faster |
| reshape | 1,024 elements | 1,034.0 | 354.0 | 2.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 650.0 | 2.92× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,850.5 | 2,000.0 | 2.93× faster |
| eye | 2 × 2 | 1,356.5 | 463.5 | 2.93× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,405.0 | 820.0 | 2.93× faster |
| rad2deg | 1,024 elements | 1,702.4 | 579.5 | 2.94× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,950.0 | 660.1 | 2.95× faster |
| vstack | 3 elements | 2,490.0 | 841.5 | 2.96× faster |
| degrees | 1,024 elements | 1,766.8 | 596.4 | 2.96× faster |
| intp | scalar 1,024 | 385.5 | 130.0 | 2.97× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,550.5 | 2.97× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,050.0 | 1,700.0 | 2.97× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.0 | 1,800.5 | 2.97× faster |
| integer operator.positive | 1,024 elements, int64 | 694.6 | 233.7 | 2.97× faster |
| around.decimals | 3 elements | 3,179.0 | 1,069.5 | 2.97× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,650.5 | 1,900.0 | 2.97× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,915.0 | 980.0 | 2.97× faster |
| int64 | scalar 1,024 | 385.5 | 129.5 | 2.98× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,435.0 | 480.1 | 2.99× faster |
| count nonzero | 3 elements | 439.5 | 147.0 | 2.99× faster |
| integer positive | 1,024 elements, int64 | 656.7 | 219.1 | 3.00× faster |
| interp | 3 elements | 920.5 | 307.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: stack | 8 × 3, float64 | 3,000.0 | 1,000.0 | 3.00× faster |
| array equiv | 1,024 elements | 3,291.0 | 1,085.5 | 3.03× faster |
| round.decimals | 3 elements | 3,229.0 | 1,058.0 | 3.05× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| isneginf | 1,024 elements | 2,242.0 | 733.5 | 3.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,050.5 | 2,300.0 | 3.07× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,500.0 | 3.07× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,380.0 | 450.0 | 3.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.5 | 1,400.0 | 3.07× faster |
| array equal | 1,024 elements | 2,368.5 | 770.5 | 3.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,150.5 | 2,000.0 | 3.08× faster |
| diag | 32 elements | 1,856.5 | 603.0 | 3.08× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,550.1 | 1,150.0 | 3.09× faster |
| integer operator.true divide | 3 elements, int64 | 949.1 | 306.8 | 3.09× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,800.0 | 900.0 | 3.11× faster |
| interp.unordered | 3 elements | 892.0 | 286.5 | 3.11× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,930.1 | 940.0 | 3.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 2,200.0 | 700.0 | 3.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 17,565.2 | 5,575.0 | 3.15× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| trace | 32 × 32 | 1,574.0 | 495.5 | 3.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,450.0 | 1,400.0 | 3.18× faster |
| Arguments: index range | 512 × 3, float64 | 27,860.3 | 8,760.1 | 3.18× faster |
| int64 | scalar 3 | 410.5 | 129.0 | 3.18× faster |
| ptp | 1,024 elements | 3,165.0 | 993.0 | 3.19× faster |
| Array method: any | 3 elements | 1,259.5 | 394.5 | 3.19× faster |
| reshape | 3 elements | 1,032.5 | 322.0 | 3.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| intp | scalar 3 | 415.5 | 129.0 | 3.22× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,800.0 | 3.22× faster |
| fliplr | 1,024 elements | 511.0 | 157.5 | 3.24× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 743.2 | 229.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 800.0 | 3.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.5 | 1,600.0 | 3.25× faster |
| fliplr | 3 elements | 508.5 | 156.0 | 3.26× faster |
| Output reuse: clip | 8 × 3, float64 | 2,610.0 | 800.0 | 3.26× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.5 | 1,900.0 | 3.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,350.5 | 2,250.5 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,400.5 | 3.28× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.5 | 1,300.0 | 3.31× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| array equiv | 3 elements | 2,180.5 | 656.0 | 3.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.5 | 600.0 | 3.33× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,010.0 | 600.0 | 3.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,200.0 | 1,250.0 | 3.36× faster |
| sort | 3 elements, non-monotonic | 1,061.0 | 315.5 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 30,700.0 | 9,100.5 | 3.37× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,001.0 | 8,300.0 | 3.37× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,100.0 | 1,800.0 | 3.39× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,900.0 | 560.0 | 3.39× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,300.1 | 1,560.0 | 3.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| eye | 32 × 32 | 1,852.5 | 539.0 | 3.44× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.5 | 1,600.0 | 3.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,500.0 | 3.47× faster |
| full | 1,024 elements | 1,103.0 | 318.0 | 3.47× faster |
| distance | 1,024 elements | 3,105.6 | 889.8 | 3.49× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,370.1 | 2,110.0 | 3.49× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,310.0 | 375.0 | 3.49× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,800.0 | 800.0 | 3.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,750.0 | 500.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,300.0 | 370.0 | 3.51× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,450.5 | 3.52× faster |
| count nonzero | 1,024 elements | 1,010.5 | 287.0 | 3.52× faster |
| searchsorted | 1,024 elements | 13,598.2 | 3,859.6 | 3.52× faster |
| matmul | 3 elements | 827.3 | 234.6 | 3.53× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,350.0 | 4,350.0 | 3.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,100.5 | 4,500.0 | 3.58× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,635.2 | 2,970.0 | 3.58× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 2,150.5 | 600.0 | 3.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,950.5 | 1,100.0 | 3.59× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| Array protocol: iter | 3 int64 elements | 813.0 | 225.8 | 3.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,050.0 | 3.62× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,810.1 | 500.1 | 3.62× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 940.4 | 259.8 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,400.0 | 3,700.0 | 3.62× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,300.0 | 4,500.0 | 3.62× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,140.0 | 590.0 | 3.63× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 960.2 | 263.9 | 3.64× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,640.0 | 1,000.0 | 3.64× faster |
| split | 3 elements | 13,119.7 | 3,604.0 | 3.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,400.0 | 3.64× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,830.0 | 500.0 | 3.66× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,830.1 | 500.0 | 3.66× faster |
| stack | 1,024 elements | 3,804.2 | 1,039.0 | 3.66× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,395.1 | 1,200.0 | 3.66× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,400.0 | 4,200.5 | 3.67× faster |
| array equal | 3 elements | 1,726.0 | 470.5 | 3.67× faster |
| 2D vector addition | indexed row, tuple as left operand | 956.7 | 260.4 | 3.67× faster |
| Array protocol: iter | 1,024 int64 elements | 40,169.5 | 10,889.1 | 3.69× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 983.4 | 266.0 | 3.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,450.0 | 3,900.0 | 3.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,450.0 | 3,900.0 | 3.71× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,560.0 | 960.1 | 3.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,100.0 | 3,800.0 | 3.71× faster |
| frombuffer.offset | 3 elements | 681.0 | 183.5 | 3.71× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,040.0 | 280.0 | 3.71× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 979.4 | 262.9 | 3.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,012.7 | 271.5 | 3.73× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,700.1 | 1,260.0 | 3.73× faster |
| isposinf | 1,024 elements | 2,899.5 | 777.0 | 3.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,200.5 | 3,800.0 | 3.74× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,004.0 | 268.2 | 3.74× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| trace | 1 × 3 | 1,534.0 | 409.0 | 3.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,150.5 | 3,500.0 | 3.76× faster |
| integer operator.matmul | 3 elements, int64 | 806.1 | 214.4 | 3.76× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,007.6 | 267.7 | 3.76× faster |
| diff | 1,024 elements | 3,764.0 | 1,000.0 | 3.76× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,029.3 | 273.2 | 3.77× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,950.5 | 3,700.0 | 3.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,200.0 | 3,500.0 | 3.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,200.0 | 3,500.0 | 3.77× faster |
| 3D vector addition | indexed row, tuple as left operand | 996.3 | 263.8 | 3.78× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,003.2 | 265.5 | 3.78× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,007.4 | 266.6 | 3.78× faster |
| broadcast arrays | 1,024 elements | 1,801.0 | 476.5 | 3.78× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,023.6 | 270.8 | 3.78× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 992.3 | 261.9 | 3.79× faster |
| outer | 1,024 elements | 12,650.2 | 3,330.5 | 3.80× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,660.0 | 700.0 | 3.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,900.0 | 500.0 | 3.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,000.0 | 2,100.0 | 3.81× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,039.0 | 271.3 | 3.83× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,014.9 | 264.7 | 3.83× faster |
| argmin | 1,024 elements | 1,603.5 | 417.5 | 3.84× faster |
| positive | 1,024 elements | 944.8 | 245.9 | 3.84× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,450.5 | 3,500.0 | 3.84× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,770.0 | 980.0 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,350.5 | 3,200.0 | 3.86× faster |
| frombuffer.offset | 1,024 elements | 710.5 | 183.5 | 3.87× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,050.5 | 1,300.0 | 3.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,600.0 | 3,500.0 | 3.89× faster |
| diff | 3 elements | 2,756.5 | 707.5 | 3.90× faster |
| Array method: sum | 3 elements | 641.0 | 164.5 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,100.0 | 3.91× faster |
| broadcast arrays | 3 elements | 1,744.5 | 445.5 | 3.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,250.0 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,900.5 | 3,800.0 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,300.0 | 3.92× faster |
| broadcast shapes | 1,024 elements | 1,609.0 | 410.0 | 3.92× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,335.1 | 340.0 | 3.93× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,320.1 | 2,370.0 | 3.93× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,865.1 | 980.0 | 3.94× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,600.0 | 3,700.0 | 3.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,401.0 | 3,900.0 | 3.95× faster |
| Output reuse: radians | 512 × 3, float64 | 2,410.0 | 610.0 | 3.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,700.0 | 3,200.0 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,100.5 | 3,300.0 | 3.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,500.0 | 3,400.5 | 3.97× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,300.5 | 3,600.0 | 3.97× faster |
| full like | 1,024 elements | 1,406.5 | 354.0 | 3.97× faster |
| stack | 3 elements | 2,534.1 | 637.0 | 3.98× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,550.5 | 3,900.0 | 3.99× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,750.1 | 940.0 | 3.99× faster |
| ravel multi index | 3 elements | 1,068.0 | 267.5 | 3.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,000.0 | 2,000.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| flatnonzero | 3 elements | 1,590.5 | 396.0 | 4.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,700.5 | 3,900.0 | 4.03× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,670.0 | 1,155.1 | 4.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,750.5 | 3,400.0 | 4.04× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 14,000.0 | 3,450.5 | 4.06× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,380.0 | 340.0 | 4.06× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,100.0 | 1,500.0 | 4.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,501.0 | 1,350.0 | 4.07× faster |
| rollaxis | 1 × 3 | 941.5 | 230.5 | 4.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,100.0 | 4.09× faster |
| moveaxis | 1 × 3 | 4,049.1 | 986.5 | 4.10× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,450.0 | 3,500.0 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| Array protocol: reversed | 1,024 int64 elements | 45,658.6 | 11,040.1 | 4.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,650.5 | 3,300.0 | 4.14× faster |
| moveaxis | 16 × 64 | 3,987.6 | 963.5 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,300.0 | 3,200.0 | 4.16× faster |
| Arguments: searchsorted right | 512 elements | 1,330.0 | 320.0 | 4.16× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,800.0 | 3,800.0 | 4.16× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,630.0 | 1,110.0 | 4.17× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,340.1 | 320.1 | 4.19× faster |
| determinant | 32 × 32 | 10,890.1 | 2,599.2 | 4.19× faster |
| linalg.det | 32 × 32 | 10,817.1 | 2,580.9 | 4.19× faster |
| Output reuse: cumsum | 512 × 3, float64 | 9,140.1 | 2,180.0 | 4.19× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 1,000.0 | 4.20× faster |
| broadcast shapes | 3 elements | 1,633.0 | 388.5 | 4.20× faster |
| linspace: dtype=int64 | 512 samples | 8,615.1 | 2,040.1 | 4.22× faster |
| ix  | 1,024 elements | 3,064.4 | 725.4 | 4.22× faster |
| identity | 2 × 2 | 2,071.5 | 489.0 | 4.24× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,300.0 | 2,900.5 | 4.24× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 780.3 | 183.9 | 4.24× faster |
| 2D vector addition | existing row, tuple as left operand | 786.6 | 185.3 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,100.0 | 1,200.0 | 4.25× faster |
| 3D vector subtraction | existing row, tuple as right operand | 826.5 | 194.3 | 4.25× faster |
| interp.unordered | 1,024 elements | 56,334.2 | 13,218.2 | 4.26× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 812.7 | 190.0 | 4.28× faster |
| Arguments: index range | 8 × 3, float64 | 3,080.1 | 720.0 | 4.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,000.0 | 1,400.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| where | 3 elements | 934.4 | 218.0 | 4.29× faster |
| 2D vector subtraction | existing row, tuple as left operand | 789.8 | 183.9 | 4.29× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,620.0 | 610.0 | 4.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,100.5 | 3,500.0 | 4.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,100.5 | 3,500.0 | 4.31× faster |
| 3D vector addition | existing row, tuple as left operand | 816.8 | 189.3 | 4.31× faster |
| cumsum | 1,024 elements | 5,621.1 | 1,302.0 | 4.32× faster |
| 3D vector subtraction | existing row, tuple as left operand | 813.7 | 188.4 | 4.32× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 801.3 | 185.3 | 4.32× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,800.0 | 1,800.0 | 4.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| full | 3 elements | 746.0 | 172.0 | 4.34× faster |
| 2D vector addition | existing row, tuple as right operand | 797.9 | 183.5 | 4.35× faster |
| amax | 1,024 elements | 1,922.2 | 440.8 | 4.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 828.1 | 189.3 | 4.37× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,600.1 | 2,190.1 | 4.38× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 801.3 | 182.8 | 4.38× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,065.0 | 470.0 | 4.39× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 32,135.4 | 7,310.1 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,500.0 | 1,700.0 | 4.41× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,150.1 | 940.0 | 4.42× faster |
| amin | 1,024 elements | 1,947.9 | 440.9 | 4.42× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 826.1 | 186.9 | 4.42× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 3,100.0 | 700.0 | 4.43× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 806.0 | 181.8 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,150.0 | 4.43× faster |
| repeat | 3 elements | 1,565.5 | 353.0 | 4.43× faster |
| 2D vector subtraction | existing row, tuple as right operand | 802.6 | 180.9 | 4.44× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,875.2 | 2,450.1 | 4.44× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 829.0 | 186.5 | 4.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 1,300.0 | 4.46× faster |
| rollaxis | 16 × 64 | 1,025.5 | 229.5 | 4.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 1,250.0 | 4.48× faster |
| ix  | 3 elements | 3,110.6 | 693.4 | 4.49× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,545.2 | 2,350.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,600.0 | 800.0 | 4.50× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| 3D vector addition | existing row, tuple as right operand | 828.2 | 183.8 | 4.51× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,120.0 | 470.0 | 4.51× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,900.0 | 1,300.0 | 4.54× faster |
| Output reuse: sum | 512 × 3, float64 | 9,125.1 | 2,010.0 | 4.54× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| identity | 32 × 32 | 2,570.5 | 565.0 | 4.55× faster |
| Arguments: clip aliases | 512 × 3, float64 | 4,015.1 | 880.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| all | 1,024 elements | 3,175.4 | 694.0 | 4.58× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,655.0 | 580.0 | 4.58× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,670.1 | 800.0 | 4.59× faster |
| take | 3 elements | 1,234.5 | 268.0 | 4.61× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 650.0 | 4.62× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,400.1 | 520.0 | 4.62× faster |
| zeros like: dtype=bool | 8 elements | 1,250.0 | 270.0 | 4.63× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,400.0 | 950.1 | 4.63× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| hstack | 1,024 elements | 2,552.1 | 550.3 | 4.64× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,250.5 | 700.0 | 4.64× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,250.5 | 700.0 | 4.64× faster |
| unique: return counts | 512 elements | 14,925.2 | 3,210.0 | 4.65× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| vecdot | 3 elements | 889.0 | 190.5 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| deg2rad | 1,024 elements | 1,780.7 | 377.4 | 4.72× faster |
| Array method: any | 1,024 elements | 1,921.0 | 407.0 | 4.72× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| Arguments: searchsorted right | 8 elements | 1,300.0 | 275.0 | 4.73× faster |
| expand dims | 1,024 elements | 2,346.0 | 495.5 | 4.73× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,730.1 | 1,420.1 | 4.74× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,705.1 | 780.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 650.0 | 4.77× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,320.0 | 900.0 | 4.80× faster |
| ones | 1,024 elements | 1,337.8 | 278.7 | 4.80× faster |
| expand dims | 3 elements | 2,289.0 | 476.5 | 4.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,630.0 | 750.0 | 4.84× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 30,100.0 | 6,200.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,400.0 | 700.0 | 4.86× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,700.0 | 350.0 | 4.86× faster |
| Arguments: unique equal nan | 512 elements | 13,705.2 | 2,810.0 | 4.88× faster |
| full like | 3 elements | 1,037.0 | 212.5 | 4.88× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,515.1 | 720.0 | 4.88× faster |
| Output reuse: std | 512 × 3, float64 | 31,105.4 | 6,365.0 | 4.89× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,790.0 | 570.0 | 4.89× faster |
| 2D vector cross product | pre-existing rows | 550.0 | 111.9 | 4.92× faster |
| fabs | 1,024 elements | 2,007.5 | 408.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,000.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,500.0 | 700.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| radians | 1,024 elements | 1,783.7 | 356.7 | 5.00× faster |
| indices | 32 × 32 | 4,084.1 | 814.0 | 5.02× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,720.0 | 740.0 | 5.03× faster |
| unique: return index | 512 elements | 14,675.1 | 2,900.0 | 5.06× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,550.0 | 700.0 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,550.5 | 700.0 | 5.07× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,550.5 | 700.0 | 5.07× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,060.4 | 6,120.1 | 5.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 650.0 | 5.08× faster |
| inner | 3 elements | 787.0 | 155.0 | 5.08× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,015.4 | 6,095.1 | 5.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 1,100.0 | 5.09× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,000.0 | 5.10× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 30,101.0 | 5,900.0 | 5.10× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,340.0 | 850.0 | 5.11× faster |
| Output reuse: var | 512 × 3, float64 | 30,305.4 | 5,935.1 | 5.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,150.5 | 1,400.0 | 5.11× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,490.0 | 680.0 | 5.13× faster |
| Arguments: std correction | 512 × 3, float64 | 31,065.4 | 6,050.1 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,560.1 | 2,820.0 | 5.16× faster |
| Arguments: var correction | 512 × 3, float64 | 29,910.4 | 5,790.1 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.5 | 600.0 | 5.17× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,025.2 | 1,745.1 | 5.17× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,500.0 | 290.0 | 5.17× faster |
| cross | 1,024 × 3 | 30,989.4 | 5,986.1 | 5.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 1,100.0 | 5.18× faster |
| zeros like: dtype=bool | 512 elements | 1,350.0 | 260.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,300.0 | 1,400.0 | 5.21× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 650.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| Arguments: array split axis | 8 × 3, float64 | 7,890.1 | 1,500.0 | 5.26× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,210.1 | 610.0 | 5.26× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 1,100.0 | 5.27× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,855.3 | 3,760.1 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,945.4 | 5,660.1 | 5.29× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,920.4 | 5,635.1 | 5.31× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,200.0 | 600.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.5 | 900.0 | 5.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,401.0 | 1,200.0 | 5.33× faster |
| zeros like: dtype=float | 8 elements | 1,230.0 | 230.0 | 5.35× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,020.1 | 750.0 | 5.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,900.0 | 1,100.0 | 5.36× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,260.1 | 790.1 | 5.39× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 600.0 | 5.42× faster |
| zeros like: dtype=int | 8 elements | 1,300.0 | 240.0 | 5.42× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,250.5 | 600.0 | 5.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,250.5 | 600.0 | 5.42× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,800.0 | 700.0 | 5.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,600.5 | 1,400.0 | 5.43× faster |
| broadcast to | 3 elements | 3,370.0 | 620.0 | 5.44× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,350.0 | 1,350.5 | 5.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,100.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.0 | 1,300.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,300.0 | 5.46× faster |
| Array method: all | 3 elements | 1,340.7 | 245.4 | 5.46× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 26,800.0 | 4,900.0 | 5.47× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,650.0 | 300.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,815.0 | 330.0 | 5.50× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,370.0 | 430.0 | 5.51× faster |
| array | 1,024 elements | 28,166.4 | 5,108.8 | 5.51× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 1,300.0 | 5.54× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,310.1 | 1,500.1 | 5.54× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,100.0 | 5.55× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 900.5 | 5.55× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,600.1 | 1,365.1 | 5.57× faster |
| meshgrid | two 32-element vectors | 17,617.7 | 3,159.5 | 5.58× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,395.0 | 250.0 | 5.58× faster |
| outer | 3 elements | 2,190.0 | 391.0 | 5.60× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,860.0 | 330.0 | 5.64× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,650.5 | 1,000.0 | 5.65× faster |
| operator.matmul | 3 elements | 829.5 | 146.5 | 5.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,700.0 | 300.0 | 5.67× faster |
| ones like | 1,024 elements | 1,665.0 | 293.5 | 5.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,250.0 | 1,100.0 | 5.68× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,400.0 | 1,300.0 | 5.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 1,300.0 | 5.69× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,000.1 | 870.0 | 5.75× faster |
| broadcast to | 1,024 elements | 3,427.0 | 594.0 | 5.77× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,220.9 | 11,625.1 | 5.78× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.5 | 1,100.0 | 5.82× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 600.5 | 5.83× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,440.0 | 590.0 | 5.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D vector dot product | pre-existing rows | 633.5 | 108.3 | 5.85× faster |
| 3D vector dot product | pre-existing rows | 634.2 | 108.4 | 5.85× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,835.2 | 3,365.1 | 5.89× faster |
| dot | 3 elements | 633.0 | 107.0 | 5.92× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,495.0 | 590.1 | 5.92× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 57,495.7 | 9,700.1 | 5.93× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,440.1 | 580.0 | 5.93× faster |
| ravel multi index | 1,024 elements | 5,020.1 | 839.0 | 5.98× faster |
| zeros like: dtype=int | 512 elements | 1,560.0 | 260.0 | 6.00× faster |
| sum | 1,024 elements | 2,090.3 | 346.1 | 6.04× faster |
| Output reuse: prod | 512 × 3, float64 | 8,865.1 | 1,460.1 | 6.07× faster |
| Array method: mean | 1,024 elements | 3,467.5 | 571.0 | 6.07× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,000.0 | 6.10× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,520.9 | 11,225.2 | 6.10× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 25,950.5 | 4,250.0 | 6.11× faster |
| Output reuse: mean | 512 × 3, float64 | 12,475.2 | 2,030.0 | 6.15× faster |
| zeros like: dtype=float | 512 elements | 1,600.0 | 260.0 | 6.15× faster |
| clip | 1,024 elements | 3,221.6 | 521.9 | 6.17× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,845.1 | 1,270.0 | 6.18× faster |
| Output reuse: ptp | 512 × 3, float64 | 35,645.5 | 5,770.1 | 6.18× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Array protocol: contains | 1,024 int64 elements | 2,430.1 | 388.7 | 6.25× faster |
| ptp | 3 elements | 2,470.0 | 391.0 | 6.32× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 900.0 | 6.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 3,200.0 | 500.0 | 6.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,070.1 | 790.0 | 6.42× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,840.1 | 280.0 | 6.57× faster |
| random.uniform | 3 elements | 2,107.0 | 320.5 | 6.57× faster |
| 3D vector squared length | pre-existing rows | 699.6 | 106.1 | 6.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,650.0 | 1,000.0 | 6.65× faster |
| 2D vector squared length | pre-existing rows | 703.1 | 105.7 | 6.65× faster |
| Output reuse: prod | 8 × 3, float64 | 2,275.0 | 340.0 | 6.69× faster |
| Arguments: interp period | 8 elements | 11,000.1 | 1,640.0 | 6.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,700.5 | 700.0 | 6.72× faster |
| Output reuse: sum | 8 × 3, float64 | 2,420.1 | 360.0 | 6.72× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,050.5 | 900.0 | 6.72× faster |
| ones | 3 elements | 975.2 | 144.9 | 6.73× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,760.0 | 260.0 | 6.77× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 64,705.9 | 9,545.1 | 6.78× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,145.1 | 750.0 | 6.86× faster |
| linspace: dtype=float64 | 512 samples | 7,075.1 | 1,030.1 | 6.87× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,160.1 | 1,040.0 | 6.88× faster |
| argmax | 3 elements | 1,275.0 | 185.0 | 6.89× faster |
| meshgrid | two 3-element vectors | 15,901.2 | 2,306.0 | 6.90× faster |
| around | 3 elements | 1,453.0 | 210.0 | 6.92× faster |
| ones like | 3 elements | 1,283.5 | 185.5 | 6.92× faster |
| Output reuse: amin | 8 × 3, float64 | 2,500.1 | 360.0 | 6.94× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,595.1 | 940.0 | 7.02× faster |
| argsort | 3 elements, non-monotonic | 1,626.0 | 231.0 | 7.04× faster |
| linspace: dtype=bool | 512 samples | 7,895.1 | 1,120.0 | 7.05× faster |
| Output reuse: amax | 512 × 3, float64 | 18,475.3 | 2,620.0 | 7.05× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,550.5 | 500.0 | 7.10× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,990.0 | 280.0 | 7.11× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,390.2 | 2,020.0 | 7.12× faster |
| Output reuse: amax | 8 × 3, float64 | 2,580.1 | 360.0 | 7.17× faster |
| isneginf | 3 elements | 1,526.0 | 212.5 | 7.18× faster |
| searchsorted | 3 elements | 1,123.5 | 156.0 | 7.20× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,460.0 | 340.0 | 7.24× faster |
| hstack | 3 elements | 1,710.7 | 234.7 | 7.29× faster |
| squared length | 3 elements | 743.5 | 102.0 | 7.29× faster |
| std | 1,024 elements | 13,193.7 | 1,810.0 | 7.29× faster |
| Output reuse: all | 8 × 3, float64 | 2,430.1 | 330.0 | 7.36× faster |
| argwhere | 1,024 elements | 6,479.9 | 878.4 | 7.38× faster |
| tile | 1,024 elements | 5,380.1 | 728.0 | 7.39× faster |
| Output reuse: amin | 512 × 3, float64 | 18,600.2 | 2,500.0 | 7.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,200.5 | 1,900.0 | 7.47× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 12,000.0 | 1,600.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,955.1 | 390.0 | 7.58× faster |
| diagflat | 32 elements | 5,735.6 | 754.0 | 7.61× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| Array method: mean | 3 elements | 3,047.0 | 391.0 | 7.79× faster |
| linspace: dtype=int64 | 8 samples | 7,015.1 | 890.0 | 7.88× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,750.0 | 600.0 | 7.92× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,785.1 | 980.0 | 7.94× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,170.1 | 650.0 | 7.95× faster |
| interp.periodic | 3 elements | 11,405.6 | 1,427.5 | 7.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,800.0 | 600.0 | 8.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,000.5 | 500.0 | 8.00× faster |
| argmin | 3 elements | 1,490.5 | 185.5 | 8.04× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,410.1 | 670.0 | 8.07× faster |
| linspace: endpoint=False | 512 samples | 5,860.1 | 720.0 | 8.14× faster |
| Output reuse: any | 8 × 3, float64 | 2,610.0 | 320.1 | 8.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,900.0 | 1,700.0 | 8.18× faster |
| round | 3 elements | 1,335.8 | 162.7 | 8.21× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| indices | 2 × 2 | 2,893.0 | 350.5 | 8.25× faster |
| zeros like | 3 elements | 1,276.8 | 153.9 | 8.30× faster |
| linspace | 1,024 elements | 6,770.2 | 814.9 | 8.31× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,985.1 | 720.0 | 8.31× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,200.0 | 1,700.0 | 8.35× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,350.1 | 1,115.0 | 8.39× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,955.0 | 230.0 | 8.50× faster |
| Array protocol: repr | 1,024 int64 elements | 50,010.7 | 5,826.6 | 8.58× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,780.1 | 440.0 | 8.59× faster |
| prod | 3 elements | 1,865.5 | 217.0 | 8.60× faster |
| diagflat | 3 elements | 5,055.1 | 585.5 | 8.63× faster |
| linspace: array endpoints, axis=1 | 512 samples | 29,375.3 | 3,400.0 | 8.64× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,900.1 | 680.1 | 8.68× faster |
| linspace: retstep=True | 512 samples | 6,595.1 | 760.1 | 8.68× faster |
| zeros like | 1,024 elements | 1,816.5 | 206.9 | 8.78× faster |
| isposinf | 3 elements | 1,893.5 | 215.5 | 8.79× faster |
| cumsum | 3 elements | 2,145.5 | 242.5 | 8.85× faster |
| isclose | 1,024 elements | 25,120.3 | 2,821.5 | 8.90× faster |
| Arguments: unique options | 512 elements | 35,205.5 | 3,930.0 | 8.96× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,190.2 | 1,220.0 | 9.17× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,490.1 | 270.0 | 9.22× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,510.1 | 380.0 | 9.24× faster |
| cumprod | 3 elements | 1,912.4 | 204.6 | 9.35× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,630.5 | 3,685.0 | 9.40× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,960.1 | 630.0 | 9.46× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,670.1 | 380.0 | 9.66× faster |
| unique: return index | 8 elements | 5,870.1 | 605.0 | 9.70× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,430.1 | 250.1 | 9.72× faster |
| any | 3 elements | 2,610.5 | 268.5 | 9.72× faster |
| squared distance | 3 elements | 1,165.2 | 118.0 | 9.87× faster |
| clip | 3 elements | 2,486.3 | 249.1 | 9.98× faster |
| 3D vector squared distance | pre-existing rows | 1,171.1 | 117.2 | 9.99× faster |
| mean | 1,024 elements | 4,401.6 | 437.5 | 10.06× faster |
| 2D vector squared distance | pre-existing rows | 1,170.8 | 115.8 | 10.11× faster |
| amin | 3 elements | 1,649.6 | 160.9 | 10.25× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,530.0 | 240.0 | 10.54× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,130.1 | 580.0 | 10.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,800.0 | 1,400.0 | 10.57× faster |
| linalg.det | 3 × 3 | 3,256.6 | 306.9 | 10.61× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,750.5 | 2,700.0 | 10.65× faster |
| determinant | 3 × 3 | 3,272.5 | 306.1 | 10.69× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 13,900.5 | 1,300.0 | 10.69× faster |
| linspace: dtype=float64 | 8 samples | 6,320.1 | 590.0 | 10.71× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,900.5 | 2,600.0 | 10.73× faster |
| Output reuse: all | 512 × 3, float64 | 8,750.1 | 810.0 | 10.80× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,815.0 | 260.0 | 10.83× faster |
| linspace: dtype=bool | 8 samples | 6,725.1 | 620.0 | 10.85× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,070.0 | 190.0 | 10.89× faster |
| amax | 3 elements | 1,729.5 | 158.7 | 10.90× faster |
| sum | 3 elements | 1,804.2 | 165.0 | 10.93× faster |
| nansum | 1,024 elements, finite/NaN | 9,559.6 | 869.5 | 10.99× faster |
| linspace: endpoint=False | 8 samples | 5,220.0 | 470.0 | 11.11× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,725.8 | 5,115.1 | 11.29× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,240.8 | 5,135.1 | 11.34× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,750.5 | 1,300.0 | 11.35× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,230.1 | 280.0 | 11.54× faster |
| linspace: retstep=True | 8 samples | 5,815.0 | 500.0 | 11.63× faster |
| any | 1,024 elements | 3,059.0 | 263.0 | 11.63× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 61,840.8 | 5,270.1 | 11.73× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 27,260.4 | 2,290.1 | 11.90× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,320.8 | 5,235.1 | 11.90× faster |
| 3D vector distance | pre-existing rows | 2,157.2 | 180.1 | 11.98× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,400.0 | 1,200.0 | 12.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,450.5 | 1,200.0 | 12.04× faster |
| distance | 3 elements | 2,125.6 | 176.5 | 12.04× faster |
| Output reuse: any | 512 × 3, float64 | 7,960.1 | 660.1 | 12.06× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,500.5 | 1,200.0 | 12.08× faster |
| 2D vector distance | pre-existing rows | 2,151.5 | 177.8 | 12.10× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 27,690.4 | 2,280.0 | 12.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,650.0 | 1,200.0 | 12.21× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,955.0 | 400.0 | 12.39× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,595.8 | 5,045.0 | 12.41× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,490.8 | 5,105.0 | 12.44× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 70,300.9 | 5,650.0 | 12.44× faster |
| allclose | 1,024 elements | 28,493.4 | 2,285.5 | 12.47× faster |
| roll | 3 elements | 10,461.1 | 838.0 | 12.48× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,200.0 | 1,200.0 | 12.67× faster |
| linalg.norm | 3 elements | 1,538.9 | 121.0 | 12.72× faster |
| 2D vector length (norm) | pre-existing rows | 1,564.6 | 122.6 | 12.76× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 28,780.3 | 2,250.1 | 12.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,350.0 | 1,200.0 | 12.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,400.0 | 1,200.0 | 12.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,450.0 | 1,200.0 | 12.88× faster |
| vector norm: ord=3, axis=0 | 8 elements | 5,050.1 | 390.0 | 12.95× faster |
| 3D vector length (norm) | pre-existing rows | 1,586.2 | 122.0 | 13.00× faster |
| all | 3 elements | 2,441.3 | 186.4 | 13.10× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 67,435.9 | 4,995.1 | 13.50× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,955.0 | 290.0 | 13.64× faster |
| Output reuse: mean | 8 × 3, float64 | 5,125.0 | 370.0 | 13.85× faster |
| unravel index | 1,024 elements | 14,779.7 | 1,060.5 | 13.94× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,350.5 | 450.0 | 14.11× faster |
| mean | 3 elements | 3,717.5 | 256.0 | 14.52× faster |
| roll | 1,024 elements | 15,410.7 | 1,056.5 | 14.59× faster |
| nansum | 3 elements, finite/NaN | 5,325.6 | 362.0 | 14.71× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,425.1 | 230.0 | 14.89× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 22,875.3 | 1,490.0 | 15.35× faster |
| Output reuse: std | 8 × 3, float64 | 11,950.1 | 750.1 | 15.93× faster |
| Output reuse: var | 8 × 3, float64 | 11,480.2 | 720.0 | 15.94× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 400.0 | 16.00× faster |
| normalize | 3 elements | 2,426.5 | 149.5 | 16.23× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,080.0 | 250.0 | 16.32× faster |
| linspace | 3 elements | 5,370.0 | 326.3 | 16.46× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,200.0 | 800.0 | 16.50× faster |
| 3D vector normalization | pre-existing rows | 2,536.3 | 153.4 | 16.53× faster |
| argwhere | 3 elements | 3,014.6 | 180.3 | 16.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,400.0 | 800.0 | 16.75× faster |
| 2D vector normalization | pre-existing rows | 2,536.5 | 150.8 | 16.82× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,080.1 | 360.0 | 16.89× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 346,999.5 | 20,440.2 | 16.98× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,000.0 | 800.0 | 17.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,200.5 | 800.0 | 17.75× faster |
| nanmin | 3 elements, finite/NaN | 3,609.5 | 201.0 | 17.96× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,500.5 | 800.0 | 18.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,600.5 | 800.0 | 18.25× faster |
| nanmax | 3 elements, finite/NaN | 3,739.6 | 200.5 | 18.65× faster |
| tile | 3 elements | 4,795.1 | 256.5 | 18.69× faster |
| Array protocol: contains | 3 int64 elements | 1,941.0 | 102.6 | 18.92× faster |
| unique: axis=0, return counts | 512 × 2 | 235,988.1 | 12,410.2 | 19.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 800.0 | 19.12× faster |
| unique: axis=0, return index | 512 × 2 | 249,573.2 | 12,195.2 | 20.46× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,300.0 | 600.0 | 20.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,450.5 | 700.0 | 20.64× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 271,073.5 | 12,950.2 | 20.93× faster |
| random.randint | 3 elements | 6,593.1 | 314.5 | 20.96× faster |
| Arguments: unique equal nan | 8 elements | 10,800.1 | 510.0 | 21.18× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,420.1 | 535.0 | 21.35× faster |
| linspace: array endpoints, axis=1 | 8 samples | 20,370.3 | 930.0 | 21.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,200.0 | 600.0 | 22.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,200.0 | 600.0 | 22.00× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,430.8 | 2,670.0 | 22.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,500.0 | 600.0 | 22.50× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,410.8 | 2,620.0 | 22.68× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,920.2 | 520.0 | 22.92× faster |
| Arguments: var correction | 8 × 3, float64 | 11,570.1 | 500.0 | 23.14× faster |
| unique: return counts | 8 elements | 11,710.2 | 500.0 | 23.42× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,630.8 | 2,600.1 | 23.70× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,965.8 | 2,570.1 | 23.72× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,605.2 | 480.0 | 24.18× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,105.1 | 490.0 | 24.70× faster |
| Arguments: std correction | 8 × 3, float64 | 12,110.2 | 490.1 | 24.71× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,680.8 | 2,240.1 | 26.20× faster |
| Arguments: unique options | 8 elements | 22,180.3 | 830.0 | 26.72× faster |
| unique | 3 elements | 9,301.0 | 340.8 | 27.29× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 16,500.0 | 600.0 | 27.50× faster |
| unique: return index, return counts, return inverse | 8 elements | 22,785.3 | 820.0 | 27.79× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,225.8 | 1,920.1 | 28.76× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,501.0 | 500.0 | 29.00× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,265.7 | 1,850.0 | 29.87× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 18,150.5 | 600.0 | 30.25× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,100.0 | 500.0 | 32.20× faster |
| isclose | 3 elements | 20,263.8 | 623.0 | 32.53× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,835.8 | 1,820.0 | 32.88× faster |
| std | 3 elements | 12,719.7 | 329.0 | 38.66× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 56,010.7 | 970.1 | 57.74× faster |
| allclose | 3 elements | 23,024.3 | 397.0 | 58.00× faster |
| unique: axis=0, return index | 8 × 2 | 45,020.6 | 690.0 | 65.25× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 63,950.9 | 870.0 | 73.51× faster |
| unique: axis=0, return counts | 8 × 2 | 52,570.7 | 690.0 | 76.19× faster |
| 3D vector cross product | pre-existing rows | 22,402.3 | 161.1 | 139.06× faster |
| cross | 3 elements | 22,143.3 | 157.3 | 140.77× faster |
| Array protocol: repr | 3 int64 elements | 34,978.9 | 169.2 | 206.73× faster |
| coplanar | 4 points | 29,173.9 | 75.5 | 386.41× faster |
| coplanar | 1,024 points | 1,334,020.4 | 1,592.5 | 837.69× faster |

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

# nvarray full benchmark (x86_64, linux)

Measured on Bill-WSL with Clang 21.1.8 and NumPy 2.5.5 using the shared-transcendentals integration worktree with the refined arctan bound and shared power correction. The portable kernel source SHA-256 begins with `6e298eb27707`.

**2026-12-15 12:02 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1914/1997**
Median nvarray vs NumPy: **2.58× faster** · Average nvarray vs NumPy: **4.84× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 840.0 | 2,360.1 | 2.81× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 835.0 | 2,340.1 | 2.80× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 880.0 | 2,440.1 | 2.77× slower |
| ceil **NumPy wins** | 1,024 elements | 628.2 | 1,699.6 | 2.71× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 860.0 | 2,320.0 | 2.70× slower |
| floor **NumPy wins** | 1,024 elements | 638.2 | 1,548.3 | 2.43× slower |
| trunc **NumPy wins** | 1,024 elements | 722.5 | 1,708.5 | 2.36× slower |
| rint **NumPy wins** | 1,024 elements | 707.5 | 1,513.0 | 2.14× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 12,935.2 | 18,965.3 | 1.47× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,310.1 | 17,940.3 | 1.46× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 10,915.2 | 15,400.2 | 1.41× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,880.0 | 2,610.1 | 1.39× slower |
| pow **NumPy wins** | 1,024 elements | 13,810.2 | 18,907.3 | 1.37× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 20,610.3 | 28,055.4 | 1.36× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 8,755.1 | 11,180.1 | 1.28× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,201.0 | 19,900.0 | 1.23× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 691.5 | 846.1 | 1.22× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,200.0 | 18,350.5 | 1.21× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,750.5 | 17,801.0 | 1.21× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,700.0 | 17,700.0 | 1.20× slower |
| right shift **NumPy wins** | 1,024 elements | 804.2 | 959.4 | 1.19× slower |
| random.rand **NumPy wins** | 1,024 elements | 5,907.1 | 7,036.2 | 1.19× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,100.0 | 2,500.0 | 1.19× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 712.2 | 842.8 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,901.0 | 19,900.0 | 1.18× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 721.3 | 843.0 | 1.17× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 15,700.0 | 18,300.5 | 1.17× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 728.3 | 842.1 | 1.16× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,200.1 | 8,320.1 | 1.16× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,100.0 | 17,400.0 | 1.15× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,100.0 | 17,400.0 | 1.15× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 730.4 | 841.2 | 1.15× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 732.2 | 841.8 | 1.15× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,900.0 | 18,250.5 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,200.0 | 19,701.0 | 1.15× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 21,050.5 | 24,000.5 | 1.14× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,300.5 | 19,701.0 | 1.14× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 737.4 | 839.3 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,301.0 | 19,600.5 | 1.13× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 847.8 | 956.9 | 1.13× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,500.0 | 19,701.0 | 1.13× slower |
| log **NumPy wins** | 1,024 elements | 5,249.1 | 5,907.1 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 15,600.0 | 17,400.0 | 1.12× slower |
| log1p **NumPy wins** | 1,024 elements | 6,513.6 | 7,241.7 | 1.11× slower |
| 2D arctan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 900.0 | 1,000.0 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 15,750.5 | 17,400.0 | 1.10× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 748.6 | 824.3 | 1.10× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,600.0 | 17,050.5 | 1.09× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,600.0 | 17,000.0 | 1.09× slower |
| log2 **NumPy wins** | 1,024 elements | 5,389.6 | 5,852.6 | 1.09× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,500.0 | 17,900.0 | 1.08× slower |
| vecdot **NumPy wins** | 1,024 elements | 808.0 | 868.5 | 1.07× slower |
| arctan **NumPy wins** | 1,024 elements | 6,122.6 | 6,550.6 | 1.07× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,540.0 | 4,855.1 | 1.07× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, reversed | 21,700.0 | 23,200.0 | 1.07× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,530.1 | 9,110.1 | 1.07× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,380.6 | 6,795.7 | 1.07× slower |
| power **NumPy wins** | 1,024 elements | 15,501.2 | 16,461.2 | 1.06× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 20,465.3 | 21,730.3 | 1.06× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 659.7 | 697.7 | 1.06× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,800.0 | 16,700.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 120.0 | 125.5 | 1.05× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 7,515.1 | 7,830.1 | 1.04× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,201.0 | 16,800.0 | 1.04× slower |
| fmin.different **NumPy wins** | 1,024 elements | 689.0 | 712.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 120.0 | 124.0 | 1.03× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,100.0 | 16,601.0 | 1.03× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,385.1 | 9,670.2 | 1.03× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,000.2 | 10,300.1 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 122.0 | 125.5 | 1.03× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,500.0 | 1,540.1 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 121.5 | 124.5 | 1.02× slower |
| true divide **NumPy wins** | 1,024 elements | 910.1 | 932.0 | 1.02× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,450.5 | 15,800.0 | 1.02× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 15,860.2 | 16,210.2 | 1.02× slower |
| divide **NumPy wins** | 1,024 elements | 910.4 | 930.3 | 1.02× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,500.5 | 16,800.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 76.1 | 77.4 | 1.02× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 626.2 | 634.0 | 1.01× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,200.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| Array protocol: len | 3 int64 elements | 75.8 | 75.6 | 1.00× faster |
| fmax | 1,024 elements | 808.5 | 801.0 | 1.01× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,160.1 | 2,130.0 | 1.01× faster |
| isfinite | 1,024 elements | 665.5 | 649.5 | 1.02× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,815.1 | 5,670.1 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,800.0 | 14,400.0 | 1.03× faster |
| expm1 | 1,024 elements | 5,215.1 | 5,063.6 | 1.03× faster |
| Array method: tolist | 1,024 elements | 23,846.3 | 23,092.3 | 1.03× faster |
| Array method: transpose | 1,024 elements | 280.0 | 269.0 | 1.04× faster |
| Array method: tolist | 3 elements | 200.0 | 191.5 | 1.04× faster |
| fmin | 1,024 elements | 793.0 | 756.0 | 1.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,050.5 | 16,200.0 | 1.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 17,100.0 | 16,200.0 | 1.06× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,800.0 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 180.0 | 170.0 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 180.0 | 170.0 | 1.06× faster |
| integer minimum | 1,024 elements, int64 | 686.2 | 647.8 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 129,227.4 | 121,898.7 | 1.06× faster |
| left shift | 1,024 elements | 730.0 | 686.2 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 109,253.4 | 102,254.8 | 1.07× faster |
| integer operator.equal | 1,024 elements, int64 | 676.4 | 630.9 | 1.07× faster |
| integer maximum | 1,024 elements, int64 | 696.5 | 647.2 | 1.08× faster |
| exp | 1,024 elements | 5,306.1 | 4,900.6 | 1.08× faster |
| Output reuse: isinf | 512 × 3, float64 | 760.0 | 700.0 | 1.09× faster |
| operator.left shift | 1,024 elements | 751.2 | 691.2 | 1.09× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,440.0 | 1,310.0 | 1.10× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,600.1 | 4,170.0 | 1.10× faster |
| random.uniform | 1,024 elements | 7,919.7 | 7,147.7 | 1.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| logical not | 1,024 elements | 1,046.0 | 941.4 | 1.11× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,390.0 | 1,250.0 | 1.11× faster |
| Output reuse: log1p | 8 × 3, float64 | 580.0 | 520.0 | 1.12× faster |
| Array method: tobytes | 1,024 elements | 277.1 | 246.4 | 1.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| integer operator.not equal | 1,024 elements, int64 | 709.7 | 628.9 | 1.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,050.0 | 2,700.0 | 1.13× faster |
| bincount | 1,024 elements | 1,258.0 | 1,113.0 | 1.13× faster |
| pow | 3 elements | 439.6 | 388.2 | 1.13× faster |
| Array method: transpose | 3 elements | 294.5 | 260.0 | 1.13× faster |
| power | 3 elements | 480.3 | 423.9 | 1.13× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,310.1 | 7,295.1 | 1.14× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 104,834.3 | 91,813.6 | 1.14× faster |
| Arguments: bincount weights | 512 elements | 1,040.1 | 910.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,482.0 | 2,170.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 330.5 | 288.0 | 1.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,100.0 | 2,700.0 | 1.15× faster |
| divmod | 1,024 elements | 8,766.2 | 7,631.3 | 1.15× faster |
| Output reuse: log | 8 × 3, float64 | 540.0 | 470.0 | 1.15× faster |
| arctan2 | 1,024 elements | 14,396.2 | 12,383.2 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 84,885.4 | 72,922.6 | 1.16× faster |
| interp | 1,024 elements | 6,177.1 | 5,305.6 | 1.16× faster |
| Output reuse: exp | 512 × 3, float64 | 7,370.1 | 6,310.1 | 1.17× faster |
| Output reuse: log2 | 8 × 3, float64 | 540.0 | 460.0 | 1.17× faster |
| Output reuse: degrees | 8 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 425.5 | 360.4 | 1.18× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| mod | 1,024 elements | 7,205.1 | 6,080.6 | 1.18× faster |
| Output reuse: arctan | 8 × 3, float64 | 570.0 | 480.0 | 1.19× faster |
| round.decimals | 1,024 elements | 4,551.6 | 3,826.1 | 1.19× faster |
| Output reuse: isnan | 512 × 3, float64 | 690.0 | 580.0 | 1.19× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,310.0 | 1,100.0 | 1.19× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 3,000.0 | 1.20× faster |
| remainder | 1,024 elements | 7,221.2 | 6,013.5 | 1.20× faster |
| Output reuse: greater equal | 512 × 3, float64 | 890.0 | 740.0 | 1.20× faster |
| Output reuse: arcsin | 8 × 3, float64 | 580.0 | 480.0 | 1.21× faster |
| square | 3 elements | 399.5 | 328.0 | 1.22× faster |
| around.decimals | 1,024 elements | 4,644.6 | 3,802.1 | 1.22× faster |
| Output reuse: expm1 | 8 × 3, float64 | 540.0 | 440.0 | 1.23× faster |
| Output reuse: power | 8 × 3, float64 | 960.0 | 780.0 | 1.23× faster |
| Array method: tobytes | 3 elements | 161.1 | 130.7 | 1.23× faster |
| Output reuse: equal | 512 × 3, float64 | 900.0 | 730.1 | 1.23× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,240.1 | 3,430.1 | 1.24× faster |
| Array method: reshape | 1,024 elements | 251.6 | 203.0 | 1.24× faster |
| Output reuse: less equal | 512 × 3, float64 | 930.0 | 750.0 | 1.24× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 232.5 | 187.5 | 1.24× faster |
| Output reuse: square | 512 × 3, float64 | 845.0 | 680.0 | 1.24× faster |
| Output reuse: greater | 512 × 3, float64 | 920.0 | 740.0 | 1.24× faster |
| Output reuse: not equal | 512 × 3, float64 | 910.0 | 730.0 | 1.25× faster |
| Arguments: astype copy | 512 × 3, float64 | 200.0 | 160.0 | 1.25× faster |
| Output reuse: trunc | 8 × 3, float64 | 450.0 | 360.0 | 1.25× faster |
| Output reuse: less | 512 × 3, float64 | 910.0 | 720.0 | 1.26× faster |
| Output reuse: log10 | 8 × 3, float64 | 610.0 | 480.0 | 1.27× faster |
| trunc | 3 elements | 405.5 | 317.0 | 1.28× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,270.0 | 990.0 | 1.28× faster |
| remainder | 3 elements | 416.1 | 324.3 | 1.28× faster |
| arccos | 1,024 elements | 6,259.4 | 4,877.8 | 1.28× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,040.0 | 810.0 | 1.28× faster |
| floor divide | 1,024 elements | 8,202.1 | 6,381.5 | 1.29× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,893.4 | 14,644.8 | 1.29× faster |
| Output reuse: floor divide | 8 × 3, float64 | 820.0 | 630.0 | 1.30× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 560.0 | 430.0 | 1.30× faster |
| Array method: ravel | 3 elements | 178.4 | 136.6 | 1.31× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 25,401.0 | 19,400.0 | 1.31× faster |
| mod | 3 elements | 422.6 | 322.6 | 1.31× faster |
| greater | 1,024 elements | 575.1 | 438.3 | 1.31× faster |
| Arguments: array copy | 8 × 3, float64 | 250.0 | 190.0 | 1.32× faster |
| Arguments: asarray copy | 8 × 3, float64 | 250.0 | 190.0 | 1.32× faster |
| Arguments: astype copy | 8 × 3, float64 | 250.0 | 190.0 | 1.32× faster |
| Arguments: fromiter count | 512 Python integers | 10,510.1 | 7,980.1 | 1.32× faster |
| subtract | 1,024 elements | 666.2 | 505.8 | 1.32× faster |
| Output reuse: exp | 8 × 3, float64 | 580.0 | 440.0 | 1.32× faster |
| unique | 1,024 elements | 11,693.2 | 8,855.3 | 1.32× faster |
| less equal | 1,024 elements | 578.2 | 437.3 | 1.32× faster |
| Output reuse: square | 8 × 3, float64 | 450.0 | 340.0 | 1.32× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,670.0 | 1,260.0 | 1.33× faster |
| less | 1,024 elements | 568.4 | 427.9 | 1.33× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 26,000.0 | 19,500.0 | 1.33× faster |
| Output reuse: signbit | 512 × 3, float64 | 680.0 | 510.0 | 1.33× faster |
| Array method: ravel | 1,024 elements | 178.3 | 133.5 | 1.34× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,580.0 | 1,180.0 | 1.34× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 2,905.2 | 2,168.7 | 1.34× faster |
| log10 | 1,024 elements | 8,199.7 | 6,095.6 | 1.35× faster |
| Output reuse: sign | 512 × 3, float64 | 1,630.1 | 1,210.0 | 1.35× faster |
| logical and | 1,024 elements | 1,538.2 | 1,138.8 | 1.35× faster |
| Arguments: tobytes order | 512 × 3, float64 | 950.0 | 700.0 | 1.36× faster |
| equal | 1,024 elements | 579.0 | 425.8 | 1.36× faster |
| around | 1,024 elements | 2,005.0 | 1,472.5 | 1.36× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,590.1 | 1,900.0 | 1.36× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 1,100.0 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 1,100.0 | 1.36× faster |
| fromiter | 1,024 elements | 20,356.5 | 14,845.8 | 1.37× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 11,740.2 | 8,540.1 | 1.37× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,400.0 | 3,200.0 | 1.38× faster |
| Output reuse: remainder | 8 × 3, float64 | 800.0 | 580.0 | 1.38× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,380.0 | 1,000.0 | 1.38× faster |
| squeeze | 1 × 3 | 341.0 | 247.0 | 1.38× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,393.4 | 14,035.8 | 1.38× faster |
| greater equal | 1,024 elements | 593.0 | 427.4 | 1.39× faster |
| vector norm: ord=3, axis=0 | 512 elements | 11,860.2 | 8,540.2 | 1.39× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 570.0 | 410.1 | 1.39× faster |
| isinf | 1,024 elements | 702.0 | 505.0 | 1.39× faster |
| float64 | scalar 3 | 190.5 | 137.0 | 1.39× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,150.0 | 1.39× faster |
| logical xor | 1,024 elements | 1,524.3 | 1,094.9 | 1.39× faster |
| float64 | scalar 1,024 | 191.0 | 137.0 | 1.39× faster |
| not equal | 1,024 elements | 599.7 | 429.6 | 1.40× faster |
| Arguments: take clip | 512 × 3, float64 | 2,685.0 | 1,920.0 | 1.40× faster |
| Output reuse: log10 | 512 × 3, float64 | 11,520.2 | 8,230.1 | 1.40× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,300.0 | 4,500.0 | 1.40× faster |
| sqrt | 1,024 elements | 1,090.1 | 776.5 | 1.40× faster |
| Array method: reshape | 3 elements | 252.6 | 177.6 | 1.42× faster |
| isnan | 1,024 elements | 586.5 | 411.5 | 1.43× faster |
| floor divide | 3 elements | 431.2 | 301.8 | 1.43× faster |
| Arguments: empty like shape | 8 × 3, float64 | 460.0 | 320.0 | 1.44× faster |
| Output reuse: less | 8 × 3, float64 | 640.0 | 445.0 | 1.44× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| Arguments: astype dtype | 8 × 3, float64 | 390.0 | 270.0 | 1.44× faster |
| nvarray | 3 elements | 200.3 | 138.1 | 1.45× faster |
| multiply | 1,024 elements | 770.5 | 530.6 | 1.45× faster |
| flip | 1,024 elements | 521.0 | 358.5 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,100.0 | 1.45× faster |
| empty | 1,024 elements | 219.7 | 150.7 | 1.46× faster |
| Output reuse: divide | 512 × 3, float64 | 1,490.0 | 1,020.0 | 1.46× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,520.1 | 1,040.0 | 1.46× faster |
| add | 1,024 elements | 743.3 | 503.3 | 1.48× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,050.0 | 710.0 | 1.48× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 2,500.0 | 1.48× faster |
| Output reuse: logical not | 8 × 3, float64 | 460.0 | 310.0 | 1.48× faster |
| log | 3 elements | 434.5 | 292.5 | 1.49× faster |
| Array method: astype | 1,024 elements | 900.6 | 603.6 | 1.49× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,225.0 | 1,490.0 | 1.49× faster |
| empty | 3 elements | 198.1 | 132.2 | 1.50× faster |
| Array method: prod | 1,024 elements | 1,818.5 | 1,212.5 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,500.0 | 3,000.0 | 1.50× faster |
| sign | 1,024 elements | 1,294.0 | 860.2 | 1.50× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,570.1 | 2,350.0 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,800.0 | 2,500.0 | 1.52× faster |
| zeros | 3 elements | 201.8 | 132.7 | 1.52× faster |
| Output reuse: sinh | 8 × 3, float64 | 700.0 | 460.0 | 1.52× faster |
| round | 1,024 elements | 2,377.9 | 1,557.8 | 1.53× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,115.0 | 730.0 | 1.53× faster |
| frombuffer.writable | 3 elements | 299.5 | 196.0 | 1.53× faster |
| flip | 3 elements | 550.0 | 359.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,600.0 | 4,300.5 | 1.53× faster |
| zeros | 1,024 elements | 320.9 | 208.8 | 1.54× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,170.0 | 760.1 | 1.54× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 940.0 | 610.0 | 1.54× faster |
| iterable | 3 elements | 176.5 | 114.5 | 1.54× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| iterable | 1,024 elements | 176.5 | 114.0 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: invert | 512 × 3, int64 | 745.1 | 480.0 | 1.55× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 730.0 | 470.0 | 1.55× faster |
| Output reuse: hypot | 512 × 3, float64 | 11,670.1 | 7,510.1 | 1.55× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| integer multiply | 1,024 elements, int64 | 775.9 | 497.6 | 1.56× faster |
| hypot | 1,024 elements | 9,050.6 | 5,795.3 | 1.56× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 55,970.7 | 35,690.5 | 1.57× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,900.0 | 13,900.0 | 1.58× faster |
| square | 1,024 elements | 711.0 | 450.0 | 1.58× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,130.0 | 715.0 | 1.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,400.0 | 1.58× faster |
| Arguments: transpose axes | 512 × 3, float64 | 650.0 | 410.0 | 1.59× faster |
| Output reuse: argmin | 512 × 3, float64 | 3,980.1 | 2,510.1 | 1.59× faster |
| array | 3 elements | 360.4 | 226.6 | 1.59× faster |
| nvarray | 1,024 elements | 298.6 | 187.7 | 1.59× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,750.0 | 1,100.0 | 1.59× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,750.0 | 1,100.0 | 1.59× faster |
| atleast 1d | 1,024 elements | 332.0 | 208.5 | 1.59× faster |
| integer operator.multiply | 1,024 elements, int64 | 796.0 | 499.3 | 1.59× faster |
| atleast 1d | 3 elements | 333.5 | 209.0 | 1.60× faster |
| frombuffer.writable | 1,024 elements | 295.0 | 184.5 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,000.0 | 2,500.0 | 1.60× faster |
| random.seed | seed value | 1,615.5 | 1,008.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,450.0 | 900.0 | 1.61× faster |
| where(condition): 1d | 8 elements | 420.1 | 260.0 | 1.62× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,050.5 | 1.62× faster |
| sqrt out | 512 elements | 850.0 | 525.0 | 1.62× faster |
| concatenate | 3 elements | 631.5 | 389.5 | 1.62× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,900.0 | 13,501.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,300.0 | 1,410.0 | 1.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.5 | 1,900.0 | 1.63× faster |
| Arguments: fromiter count | 8 Python integers | 850.0 | 520.0 | 1.63× faster |
| Output reuse: isfinite | 512 × 3, float64 | 770.0 | 470.0 | 1.64× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 57,930.7 | 35,285.5 | 1.64× faster |
| copysign | 3 elements | 409.5 | 249.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| take | 1,024 elements | 2,331.0 | 1,412.0 | 1.65× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,800.0 | 13,800.0 | 1.65× faster |
| signbit | 1,024 elements | 639.0 | 385.5 | 1.66× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,150.0 | 2,500.0 | 1.66× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,650.0 | 2,800.0 | 1.66× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,130.0 | 680.0 | 1.66× faster |
| Array method: copy | 3 elements | 294.6 | 177.2 | 1.66× faster |
| Array method: flatten | 3 elements | 277.0 | 166.5 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,250.0 | 750.0 | 1.67× faster |
| Output reuse: abs | 512 × 3, float64 | 820.0 | 490.0 | 1.67× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,600.5 | 13,501.0 | 1.67× faster |
| maximum | 1,024 elements | 744.7 | 444.5 | 1.68× faster |
| minimum | 1,024 elements | 737.9 | 439.9 | 1.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 2,500.0 | 1.68× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,600.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,500.0 | 5,600.5 | 1.70× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 560.0 | 330.0 | 1.70× faster |
| Array method: max | 1,024 elements | 834.8 | 491.9 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,650.5 | 1.70× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,070.0 | 630.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,700.5 | 5,700.0 | 1.70× faster |
| concatenate | 1,024 elements | 1,119.0 | 653.5 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,100.0 | 640.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.0 | 2,500.0 | 1.72× faster |
| Output reuse: rint | 8 × 3, float64 | 430.0 | 250.0 | 1.72× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,150.0 | 2,400.0 | 1.73× faster |
| Output reuse: add | 512 × 3, float64 | 1,090.0 | 630.0 | 1.73× faster |
| Output reuse: negative | 512 × 3, float64 | 850.0 | 490.0 | 1.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 2,300.0 | 1.74× faster |
| Array method: min | 1,024 elements | 857.0 | 492.7 | 1.74× faster |
| sinh | 1,024 elements | 11,119.3 | 6,380.1 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,500.0 | 5,450.5 | 1.74× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 820.0 | 470.0 | 1.74× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| frombuffer | 3 elements | 339.5 | 194.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,850.5 | 2,200.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.5 | 800.0 | 1.75× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,140.1 | 650.0 | 1.75× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,710.0 | 1,545.0 | 1.75× faster |
| integer absolute | 1,024 elements, int64 | 660.5 | 376.0 | 1.76× faster |
| Output reuse: divide | 8 × 3, float64 | 650.0 | 370.0 | 1.76× faster |
| Output reuse: arccos | 8 × 3, float64 | 580.0 | 330.0 | 1.76× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 740.0 | 420.0 | 1.76× faster |
| log1p | 3 elements | 388.0 | 220.0 | 1.76× faster |
| integer abs | 1,024 elements, int64 | 662.0 | 374.3 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,200.0 | 3,500.0 | 1.77× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,400.0 | 790.0 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,700.0 | 2,650.5 | 1.77× faster |
| bitwise and | 1,024 elements | 709.7 | 399.8 | 1.78× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 63,460.8 | 35,700.4 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,800.0 | 1.78× faster |
| rad2deg | 3 elements | 370.4 | 208.3 | 1.78× faster |
| integer subtract | 1,024 elements, int64 | 689.9 | 387.9 | 1.78× faster |
| arctan | 3 elements | 386.0 | 217.0 | 1.78× faster |
| expm1 | 3 elements | 383.5 | 215.5 | 1.78× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,157.1 | 2,891.4 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,950.0 | 12,300.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,000.0 | 5,600.0 | 1.79× faster |
| fabs | 3 elements | 390.5 | 218.5 | 1.79× faster |
| where(condition): 1d | 512 elements | 1,430.0 | 800.0 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,000.0 | 12,300.0 | 1.79× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 20,800.0 | 11,600.0 | 1.79× faster |
| where(condition): 2d | 8 × 2 | 700.1 | 390.0 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,200.0 | 11,800.0 | 1.80× faster |
| log2 | 3 elements | 400.0 | 222.5 | 1.80× faster |
| degrees | 3 elements | 374.3 | 208.1 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 64,055.8 | 35,560.4 | 1.80× faster |
| frombuffer | 1,024 elements | 344.5 | 191.0 | 1.80× faster |
| var | 3 elements | 10,685.7 | 5,903.6 | 1.81× faster |
| var | 1,024 elements | 12,931.8 | 7,135.2 | 1.81× faster |
| isscalar | 1,024 elements | 780.5 | 430.0 | 1.82× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,675.1 | 6,425.1 | 1.82× faster |
| subtract | 3 elements | 400.7 | 220.5 | 1.82× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 3,300.0 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 3,300.0 | 1.82× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,100.0 | 1,700.0 | 1.82× faster |
| rint | 3 elements | 380.5 | 208.5 | 1.82× faster |
| empty like | 3 elements | 374.5 | 205.0 | 1.83× faster |
| fmax | 3 elements | 460.0 | 251.5 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,400.0 | 11,700.0 | 1.83× faster |
| add | 3 elements | 405.0 | 221.3 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,600.5 | 12,301.0 | 1.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,000.5 | 13,600.0 | 1.84× faster |
| deg2rad | 3 elements | 373.7 | 203.1 | 1.84× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,200.0 | 5,000.0 | 1.84× faster |
| multiply | 3 elements | 403.7 | 219.4 | 1.84× faster |
| radians | 3 elements | 374.9 | 203.6 | 1.84× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 30,600.0 | 16,600.0 | 1.84× faster |
| atleast 2d | 1,024 elements | 560.0 | 303.5 | 1.85× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| Arguments: bincount weights | 8 elements | 610.0 | 330.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 2,700.0 | 1.85× faster |
| repeat | 1,024 elements | 2,650.1 | 1,430.5 | 1.85× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 760.1 | 410.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,850.5 | 13,400.0 | 1.85× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: transpose axes | 8 × 3, float64 | 650.0 | 350.0 | 1.86× faster |
| Arguments: empty like shape | 512 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| Output reuse: subtract | 8 × 3, float64 | 650.0 | 350.0 | 1.86× faster |
| Output reuse: multiply | 8 × 3, float64 | 650.0 | 350.0 | 1.86× faster |
| integer negative | 1,024 elements, int64 | 585.9 | 315.0 | 1.86× faster |
| Output reuse: cos | 8 × 3, float64 | 540.0 | 290.0 | 1.86× faster |
| integer operator.absolute | 1,024 elements, int64 | 671.1 | 360.3 | 1.86× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 225.0 | 1.87× faster |
| bincount | 3 elements | 413.5 | 221.5 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,300.0 | 2,300.0 | 1.87× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 443.2 | 236.3 | 1.88× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 748.0 | 398.7 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 750.5 | 400.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,200.0 | 4,900.0 | 1.88× faster |
| linalg.norm | 1,024 elements | 1,598.5 | 850.3 | 1.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,700.0 | 2,500.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,200.0 | 1,700.0 | 1.88× faster |
| sinh | 3 elements | 402.5 | 213.5 | 1.89× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,750.0 | 1.89× faster |
| Output reuse: add | 8 × 3, float64 | 660.0 | 350.0 | 1.89× faster |
| Arguments: argsort descending | 512 × 3, float64 | 11,495.1 | 6,085.0 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,505.1 | 795.0 | 1.89× faster |
| Output reuse: concatenate | 8 × 3, float64 | 890.1 | 470.0 | 1.89× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,520.1 | 2,385.1 | 1.90× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 950.0 | 500.0 | 1.90× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 761.1 | 400.1 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,500.5 | 9,700.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,200.0 | 2,200.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,200.0 | 2,200.0 | 1.91× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| fmin | 3 elements | 483.0 | 253.0 | 1.91× faster |
| isscalar | 3 elements | 820.5 | 429.0 | 1.91× faster |
| arcsin | 3 elements | 406.5 | 212.5 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,400.0 | 2,300.0 | 1.91× faster |
| normalize | 1,024 elements | 3,082.6 | 1,608.7 | 1.92× faster |
| Output reuse: sign | 8 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| integer add | 1,024 elements, int64 | 715.2 | 372.8 | 1.92× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 31,900.0 | 16,600.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 2,700.0 | 1.93× faster |
| diagonal | 1 × 3 | 842.0 | 436.5 | 1.93× faster |
| Array protocol: unpickle | 3 int64 elements | 4,699.7 | 2,434.0 | 1.93× faster |
| matmul | 1,024 elements | 849.9 | 439.7 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,300.5 | 10,500.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,100.0 | 1,600.0 | 1.94× faster |
| bitwise xor | 1,024 elements | 787.1 | 406.0 | 1.94× faster |
| Output reuse: sinh | 512 × 3, float64 | 16,670.2 | 8,590.1 | 1.94× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,700.0 | 1.94× faster |
| fromiter | 3 elements | 762.0 | 392.5 | 1.94× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 20,800.0 | 10,700.5 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,750.0 | 9,100.0 | 1.95× faster |
| bitwise or | 1,024 elements | 763.3 | 390.8 | 1.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 2,200.0 | 1.95× faster |
| sqrt out | 8 elements | 430.0 | 220.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,300.0 | 2,200.0 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,150.0 | 10,301.0 | 1.96× faster |
| sin out | 8 elements | 470.0 | 240.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,200.0 | 9,800.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 2,500.0 | 1.96× faster |
| integer operator.negative | 1,024 elements, int64 | 611.5 | 311.2 | 1.96× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 30,175.4 | 15,350.2 | 1.97× faster |
| 3D vector subtraction | pre-existing rows | 405.8 | 206.4 | 1.97× faster |
| logical or | 3 elements | 411.9 | 209.5 | 1.97× faster |
| ndim | 3 elements | 273.5 | 139.0 | 1.97× faster |
| log10 | 3 elements | 431.0 | 219.0 | 1.97× faster |
| logical xor | 3 elements | 409.4 | 208.0 | 1.97× faster |
| Array method: copy | 1,024 elements | 470.7 | 239.1 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,700.5 | 12,000.0 | 1.98× faster |
| integer operator.subtract | 1,024 elements, int64 | 715.7 | 362.1 | 1.98× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,100.1 | 2,580.0 | 1.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,350.5 | 2,200.0 | 1.98× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 30,475.4 | 15,380.2 | 1.98× faster |
| ndim | 1,024 elements | 273.5 | 138.0 | 1.98× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,370.0 | 690.1 | 1.99× faster |
| fmin.different | 3 elements | 386.5 | 194.0 | 1.99× faster |
| operator.xor | 1,024 elements | 722.8 | 362.4 | 1.99× faster |
| isfinite | 3 elements | 389.0 | 195.0 | 1.99× faster |
| isinf | 3 elements | 378.5 | 189.5 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 650.5 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 21,800.0 | 10,901.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,600.0 | 800.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,600.0 | 800.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,900.0 | 950.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 650.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,300.0 | 650.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,800.0 | 2,400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,601.0 | 2,300.0 | 2.00× faster |
| 2D vector subtraction | pre-existing rows | 407.6 | 203.6 | 2.00× faster |
| exp | 3 elements | 423.5 | 210.5 | 2.01× faster |
| Array method: astype | 3 elements | 370.3 | 183.8 | 2.01× faster |
| squeeze | 1 × 16 × 64 | 342.0 | 169.5 | 2.02× faster |
| atleast 2d | 3 elements | 613.5 | 304.0 | 2.02× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 33,995.4 | 16,835.2 | 2.02× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,050.5 | 2,500.0 | 2.02× faster |
| arcsinh | 3 elements | 443.5 | 219.5 | 2.02× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,450.0 | 2,200.0 | 2.02× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 850.0 | 420.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,650.5 | 9,700.0 | 2.03× faster |
| size | 1,024 elements | 311.0 | 153.5 | 2.03× faster |
| Output reuse: stack | 512 × 3, float64 | 7,480.1 | 3,690.1 | 2.03× faster |
| Output reuse: left shift | 8 × 3, int64 | 730.0 | 360.0 | 2.03× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,660.1 | 1,310.0 | 2.03× faster |
| 2D vector addition | pre-existing rows | 410.5 | 202.0 | 2.03× faster |
| negative | 1,024 elements | 624.8 | 307.1 | 2.03× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 570.0 | 280.0 | 2.04× faster |
| integer operator.add | 1,024 elements, int64 | 761.2 | 373.6 | 2.04× faster |
| sin | 3 elements | 415.4 | 203.7 | 2.04× faster |
| Output reuse: isfinite | 8 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,200.0 | 2.05× faster |
| Output reuse: isinf | 8 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 21,300.0 | 10,400.0 | 2.05× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,485.0 | 725.0 | 2.05× faster |
| in-place mod | 1,024 elements | 8,000.0 | 3,900.0 | 2.05× faster |
| Output reuse: right shift | 8 × 3, int64 | 720.0 | 350.0 | 2.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,700.0 | 4,700.0 | 2.06× faster |
| size | 3 elements | 311.0 | 150.5 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: vecdot | 8 × 3, float64 | 910.0 | 440.0 | 2.07× faster |
| logical or | 1,024 elements | 1,537.7 | 743.1 | 2.07× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,763.4 | 3,746.6 | 2.07× faster |
| integer power | 3 elements, int64 | 457.5 | 220.6 | 2.07× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 579.5 | 279.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,850.5 | 11,000.0 | 2.08× faster |
| Arguments: take clip | 8 × 3, float64 | 1,330.0 | 640.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,200.0 | 2,500.0 | 2.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,200.0 | 4,900.0 | 2.08× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,950.5 | 11,500.0 | 2.08× faster |
| signbit | 3 elements | 410.5 | 197.0 | 2.08× faster |
| integer pow | 3 elements, int64 | 414.7 | 199.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 2,300.0 | 2.09× faster |
| Output reuse: abs | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| Output reuse: negative | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| Output reuse: isnan | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| Output reuse: fabs | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,500.0 | 11,700.0 | 2.09× faster |
| true divide | 3 elements | 417.1 | 199.1 | 2.09× faster |
| Output reuse: positive | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| Output reuse: invert | 8 × 3, int64 | 440.0 | 210.0 | 2.10× faster |
| isnan | 3 elements | 396.0 | 189.0 | 2.10× faster |
| where(condition): 2d | 512 × 2 | 5,010.1 | 2,390.1 | 2.10× faster |
| arange | 3 elements | 428.4 | 204.1 | 2.10× faster |
| Output reuse: take | 8 × 3, float64 | 1,870.0 | 890.0 | 2.10× faster |
| Output reuse: tan | 8 × 3, float64 | 610.0 | 290.0 | 2.10× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 1,900.5 | 2.10× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,500.0 | 4,500.5 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| Output reuse: sin | 8 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| integer remainder | 1,024 elements, int64 | 7,524.7 | 3,557.0 | 2.12× faster |
| arctan2 | 3 elements | 432.7 | 204.3 | 2.12× faster |
| Array method: flatten | 1,024 elements | 496.9 | 234.5 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,300.0 | 2,500.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 2,500.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 2,500.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,400.0 | 4,900.0 | 2.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 17,200.0 | 8,100.0 | 2.12× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,300.5 | 12,850.0 | 2.12× faster |
| diagonal | 32 × 32 | 877.5 | 413.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| integer mod | 1,024 elements, int64 | 7,481.0 | 3,520.3 | 2.13× faster |
| bitwise not | 1,024 elements | 575.0 | 270.5 | 2.13× faster |
| abs | 1,024 elements | 625.7 | 294.1 | 2.13× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,466.9 | 3,975.9 | 2.13× faster |
| Output reuse: concatenate | 512 × 3, float64 | 4,880.1 | 2,290.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,600.0 | 4,500.0 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,500.0 | 2.13× faster |
| bitwise invert | 1,024 elements | 578.7 | 271.2 | 2.13× faster |
| invert | 1,024 elements | 581.5 | 272.5 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,200.0 | 2.14× faster |
| empty like | 1,024 elements | 423.0 | 198.0 | 2.14× faster |
| Output reuse: signbit | 8 × 3, float64 | 450.0 | 210.1 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 700.0 | 2.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| tan | 3 elements | 374.3 | 174.6 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,900.0 | 1,350.0 | 2.15× faster |
| squared distance | 1,024 elements | 1,587.6 | 737.5 | 2.15× faster |
| dot | 1,024 elements | 720.9 | 334.8 | 2.15× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 650.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,500.0 | 4,400.0 | 2.16× faster |
| integer floor divide | 3 elements, int64 | 425.6 | 197.1 | 2.16× faster |
| operator.divmod | 3 elements | 988.7 | 457.7 | 2.16× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,800.5 | 11,000.0 | 2.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.5 | 1,800.0 | 2.17× faster |
| column stack | 1,024 elements | 2,868.6 | 1,323.5 | 2.17× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,304.5 | 601.4 | 2.17× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,340.0 | 2,000.0 | 2.17× faster |
| bitwise xor | 3 elements | 411.9 | 189.8 | 2.17× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,390.0 | 640.0 | 2.17× faster |
| arange | 1,024 elements | 702.4 | 323.1 | 2.17× faster |
| copy | 3 elements | 511.0 | 235.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| random.randint | 1,024 elements | 13,487.8 | 6,195.6 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,600.0 | 9,000.0 | 2.18× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 17,000.0 | 7,800.0 | 2.18× faster |
| integer divmod | 3 elements, int64 | 920.4 | 422.1 | 2.18× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,530.1 | 1,160.0 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 2,200.0 | 2.18× faster |
| floor | 3 elements | 375.1 | 171.9 | 2.18× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,055.1 | 1,400.0 | 2.18× faster |
| ceil | 3 elements | 376.6 | 171.7 | 2.19× faster |
| integer true divide | 1,024 elements, int64 | 2,351.3 | 1,070.9 | 2.20× faster |
| integer divide | 1,024 elements, int64 | 2,371.1 | 1,078.0 | 2.20× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| divide | 3 elements | 427.2 | 194.1 | 2.20× faster |
| Output reuse: clip | 512 × 3, float64 | 3,130.1 | 1,420.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,200.0 | 10,050.5 | 2.21× faster |
| 3D vector component-wise division | pre-existing rows | 401.5 | 181.5 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,400.0 | 2.21× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 2,835.1 | 1,280.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,500.0 | 8,800.0 | 2.22× faster |
| equal | 3 elements | 413.3 | 186.5 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 2,300.5 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,100.0 | 3,200.0 | 2.22× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| arccos | 3 elements | 371.4 | 167.0 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,300.0 | 10,000.0 | 2.23× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,275.1 | 1,020.0 | 2.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,800.0 | 2,150.0 | 2.23× faster |
| cos | 3 elements | 414.0 | 185.4 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,351.0 | 11,800.0 | 2.23× faster |
| integer greater | 3 elements, int64 | 407.0 | 182.2 | 2.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| integer pow | 1,024 elements, int64 | 1,957.6 | 874.1 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,900.0 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,200.0 | 9,900.0 | 2.24× faster |
| integer mod | 3 elements, int64 | 419.9 | 187.1 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 400.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 2,400.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,800.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| integer absolute | 3 elements, int64 | 377.5 | 167.4 | 2.26× faster |
| squared length | 1,024 elements | 747.9 | 331.0 | 2.26× faster |
| integer abs | 3 elements, int64 | 377.4 | 167.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,700.0 | 9,600.0 | 2.26× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 680.0 | 300.0 | 2.27× faster |
| 2D vector component-wise division | pre-existing rows | 401.2 | 176.8 | 2.27× faster |
| right shift | 3 elements | 401.1 | 176.5 | 2.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 2,200.0 | 2.27× faster |
| hypot | 3 elements | 417.6 | 183.6 | 2.27× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,450.0 | 2.28× faster |
| logical and | 3 elements | 411.6 | 180.8 | 2.28× faster |
| 3D vector addition | pre-existing rows | 468.9 | 205.8 | 2.28× faster |
| 3D vector component-wise multiplication | pre-existing rows | 468.7 | 205.7 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,350.5 | 9,800.0 | 2.28× faster |
| maximum | 3 elements | 415.6 | 182.0 | 2.28× faster |
| integer operator.power | 1,024 elements, int64 | 1,967.4 | 861.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,401.0 | 11,550.5 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| Array method: all | 1,024 elements | 1,528.7 | 667.9 | 2.29× faster |
| interp.periodic | 1,024 elements | 36,877.3 | 16,109.4 | 2.29× faster |
| integer less | 3 elements, int64 | 442.4 | 193.2 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 2,400.0 | 2.29× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,200.0 | 960.0 | 2.29× faster |
| integer operator.invert | 1,024 elements, int64 | 630.9 | 275.3 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 29,200.5 | 12,700.5 | 2.30× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,380.1 | 600.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,800.0 | 11,200.0 | 2.30× faster |
| 2D vector component-wise multiplication | pre-existing rows | 467.4 | 202.6 | 2.31× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| integer greater equal | 3 elements, int64 | 412.6 | 178.7 | 2.31× faster |
| Output reuse: fmin | 8 × 3, float64 | 670.1 | 290.0 | 2.31× faster |
| nonzero | 1,024 elements | 3,060.1 | 1,324.0 | 2.31× faster |
| integer operator.remainder | 3 elements, int64 | 452.8 | 195.9 | 2.31× faster |
| greater | 3 elements | 414.2 | 179.2 | 2.31× faster |
| bitwise or | 3 elements | 402.0 | 173.9 | 2.31× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| Array protocol: pickle | 3 int64 elements | 7,093.5 | 3,064.4 | 2.31× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,900.0 | 2.32× faster |
| left shift | 3 elements | 402.6 | 173.8 | 2.32× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,200.0 | 2.32× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,000.0 | 6,900.5 | 2.32× faster |
| less | 3 elements | 409.3 | 176.5 | 2.32× faster |
| integer multiply | 3 elements, int64 | 406.8 | 175.3 | 2.32× faster |
| minimum | 3 elements | 425.9 | 183.2 | 2.32× faster |
| bitwise and | 3 elements | 403.3 | 173.1 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,150.5 | 9,500.5 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,100.0 | 900.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| inner | 1,024 elements | 923.0 | 395.5 | 2.33× faster |
| less equal | 3 elements | 413.8 | 177.1 | 2.34× faster |
| integer add | 3 elements, int64 | 404.7 | 173.0 | 2.34× faster |
| absolute | 1,024 elements | 625.4 | 267.3 | 2.34× faster |
| Output reuse: hypot | 8 × 3, float64 | 820.0 | 350.0 | 2.34× faster |
| integer equal | 3 elements, int64 | 416.7 | 177.8 | 2.34× faster |
| sign | 3 elements | 411.9 | 175.7 | 2.34× faster |
| not equal | 3 elements | 416.4 | 177.6 | 2.34× faster |
| integer subtract | 3 elements, int64 | 399.1 | 170.0 | 2.35× faster |
| greater equal | 3 elements | 416.8 | 177.4 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,901.0 | 9,300.0 | 2.35× faster |
| bitwise invert | 3 elements | 364.0 | 154.5 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,200.0 | 3,900.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,200.0 | 3,900.0 | 2.36× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,518.5 | 1,067.1 | 2.36× faster |
| bitwise not | 3 elements | 364.1 | 153.9 | 2.37× faster |
| integer remainder | 3 elements, int64 | 440.1 | 186.0 | 2.37× faster |
| integer positive | 3 elements, int64 | 373.0 | 157.5 | 2.37× faster |
| Output reuse: cos | 512 × 3, float64 | 8,410.1 | 3,550.1 | 2.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 25,600.0 | 10,800.0 | 2.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,350.0 | 2.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| integer less equal | 3 elements, int64 | 421.4 | 176.8 | 2.38× faster |
| sin out | 512 elements | 3,410.0 | 1,430.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,300.5 | 3,900.0 | 2.38× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 26,001.0 | 10,900.0 | 2.39× faster |
| operator.matmul | 1,024 elements | 890.0 | 373.0 | 2.39× faster |
| integer negative | 3 elements, int64 | 376.9 | 157.8 | 2.39× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D vector absolute value | pre-existing rows | 332.5 | 139.1 | 2.39× faster |
| positive | 3 elements | 403.8 | 168.9 | 2.39× faster |
| Arguments: interp period | 512 elements | 17,080.3 | 7,140.1 | 2.39× faster |
| invert | 3 elements | 368.0 | 153.8 | 2.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 40,460.5 | 16,905.3 | 2.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,200.0 | 3,000.0 | 2.40× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,200.5 | 3,000.0 | 2.40× faster |
| array split | 1,024 elements | 8,961.7 | 3,732.6 | 2.40× faster |
| integer not equal | 3 elements, int64 | 429.8 | 178.9 | 2.40× faster |
| logical not | 3 elements | 378.1 | 157.1 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 2,200.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 2,200.0 | 2.41× faster |
| 3D vector absolute value | pre-existing rows | 338.7 | 140.5 | 2.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,300.0 | 5,100.0 | 2.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,600.0 | 3,150.0 | 2.41× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 16,650.0 | 6,900.0 | 2.41× faster |
| integer power | 1,024 elements, int64 | 2,154.8 | 892.4 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 2,400.0 | 2.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,200.0 | 2,150.0 | 2.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,200.0 | 2,150.0 | 2.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 950.0 | 2.42× faster |
| Output reuse: sin | 512 × 3, float64 | 8,850.1 | 3,650.0 | 2.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,400.5 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,700.0 | 700.0 | 2.43× faster |
| result type | 1,024 elements | 253.9 | 104.5 | 2.43× faster |
| result type | 3 elements | 256.0 | 104.9 | 2.44× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,880.0 | 770.0 | 2.44× faster |
| Output reuse: maximum | 8 × 3, float64 | 660.0 | 270.0 | 2.44× faster |
| divmod | 3 elements | 922.4 | 377.3 | 2.44× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 710.0 | 290.0 | 2.45× faster |
| Output reuse: fmax | 8 × 3, float64 | 710.0 | 290.0 | 2.45× faster |
| integer maximum | 3 elements, int64 | 416.2 | 169.9 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,550.0 | 2.45× faster |
| cumprod | 1,024 elements | 5,429.1 | 2,213.2 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 2,200.0 | 2.45× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,750.0 | 2.46× faster |
| operator.floordiv | 3 elements | 449.4 | 182.6 | 2.46× faster |
| operator.right shift | 3 elements | 431.8 | 175.2 | 2.46× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,950.0 | 1,600.0 | 2.47× faster |
| integer minimum | 3 elements, int64 | 412.9 | 166.9 | 2.47× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,100.0 | 2.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,700.0 | 3,100.0 | 2.48× faster |
| copysign | 1,024 elements | 1,275.5 | 513.5 | 2.48× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,620.0 | 650.0 | 2.49× faster |
| abs | 3 elements | 375.5 | 150.4 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,250.0 | 1,700.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place right shift | 1,024 elements | 1,500.0 | 600.0 | 2.50× faster |
| prod | 1,024 elements | 2,708.6 | 1,082.0 | 2.50× faster |
| integer operator.bitwise and | 3 elements, int64 | 441.2 | 176.2 | 2.50× faster |
| Output reuse: tan | 512 × 3, float64 | 11,295.1 | 4,510.1 | 2.50× faster |
| where | 1,024 elements | 1,697.2 | 676.5 | 2.51× faster |
| shape | 3 elements | 287.5 | 114.5 | 2.51× faster |
| shape | 1,024 elements | 287.5 | 114.5 | 2.51× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,950.0 | 2.51× faster |
| sqrt | 3 elements | 362.4 | 144.1 | 2.51× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,350.0 | 2.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,100.0 | 2.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,100.0 | 2.52× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,900.5 | 2.53× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,050.0 | 1,600.0 | 2.53× faster |
| integer operator.less equal | 3 elements, int64 | 445.8 | 176.1 | 2.53× faster |
| integer operator.equal | 3 elements, int64 | 444.3 | 175.4 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| integer operator.greater | 3 elements, int64 | 446.8 | 176.3 | 2.53× faster |
| operator.left shift | 3 elements | 441.0 | 173.6 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,100.0 | 2,400.0 | 2.54× faster |
| operator.divmod | 1,024 elements | 9,056.9 | 3,558.5 | 2.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 550.0 | 2.55× faster |
| bool | scalar 1,024 | 294.0 | 115.5 | 2.55× faster |
| absolute | 3 elements | 373.0 | 146.1 | 2.55× faster |
| integer operator.bitwise or | 3 elements, int64 | 444.5 | 174.1 | 2.55× faster |
| integer operator.greater equal | 3 elements, int64 | 448.9 | 175.8 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,600.5 | 1,800.0 | 2.56× faster |
| integer operator.less | 3 elements, int64 | 448.9 | 175.4 | 2.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,600.0 | 2.56× faster |
| bool | scalar 3 | 295.0 | 115.0 | 2.57× faster |
| integer operator.not equal | 3 elements, int64 | 452.2 | 176.2 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,150.5 | 2,000.0 | 2.58× faster |
| integer divmod | 1,024 elements, int64 | 9,002.3 | 3,495.3 | 2.58× faster |
| Output reuse: minimum | 8 × 3, float64 | 670.0 | 260.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,900.0 | 2.58× faster |
| integer operator.multiply | 3 elements, int64 | 445.0 | 172.4 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,850.0 | 7,300.0 | 2.58× faster |
| flatnonzero | 1,024 elements | 3,700.6 | 1,433.0 | 2.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,550.5 | 600.0 | 2.58× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,640.1 | 1,020.0 | 2.59× faster |
| integer operator.power | 3 elements, int64 | 470.3 | 181.1 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: copysign | 8 × 3, float64 | 650.0 | 250.0 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,950.5 | 1,900.0 | 2.61× faster |
| integer operator.negative | 3 elements, int64 | 407.0 | 156.1 | 2.61× faster |
| 3D vector unary plus | pre-existing rows | 372.5 | 142.8 | 2.61× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| split | 1,024 elements | 9,962.7 | 3,811.1 | 2.61× faster |
| integer operator.add | 3 elements, int64 | 440.5 | 168.5 | 2.61× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,610.0 | 1,380.0 | 2.62× faster |
| integer operator.subtract | 3 elements, int64 | 437.3 | 167.1 | 2.62× faster |
| Output reuse: take | 512 × 3, float64 | 3,930.1 | 1,500.0 | 2.62× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,450.0 | 2.62× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,810.1 | 690.0 | 2.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| integer operator.invert | 3 elements, int64 | 402.7 | 153.4 | 2.63× faster |
| operator.xor | 3 elements | 459.1 | 174.8 | 2.63× faster |
| 2D vector unary plus | pre-existing rows | 374.7 | 142.4 | 2.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,900.0 | 2.63× faster |
| integer operator.positive | 3 elements, int64 | 404.1 | 153.3 | 2.64× faster |
| unravel index | 3 elements | 854.0 | 323.0 | 2.64× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,010.1 | 760.0 | 2.64× faster |
| nanmax | 1,024 elements, finite/NaN | 3,452.6 | 1,305.0 | 2.65× faster |
| copy | 1,024 elements | 823.5 | 311.0 | 2.65× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 770.0 | 290.0 | 2.66× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,500.0 | 3,200.0 | 2.66× faster |
| integer operator.absolute | 3 elements, int64 | 401.3 | 150.8 | 2.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| Output reuse: less equal | 8 × 3, float64 | 640.0 | 240.0 | 2.67× faster |
| Output reuse: round | 8 × 3, float64 | 1,320.0 | 495.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,100.5 | 9,400.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,150.5 | 3,800.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,900.0 | 9,300.0 | 2.68× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,150.5 | 6,750.5 | 2.69× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,940.1 | 720.0 | 2.69× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,550.5 | 3,900.0 | 2.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 2,400.0 | 2.71× faster |
| Output reuse: not equal | 8 × 3, float64 | 650.0 | 240.0 | 2.71× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 650.0 | 240.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,150.0 | 1,900.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,700.0 | 1,360.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,650.5 | 10,150.5 | 2.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,450.5 | 3,100.0 | 2.73× faster |
| vstack | 3 elements | 2,124.5 | 779.0 | 2.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,100.0 | 2.73× faster |
| nonzero | 3 elements | 676.5 | 248.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,600.0 | 3,150.0 | 2.73× faster |
| Array method: sum | 1,024 elements | 880.1 | 322.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,040.0 | 380.0 | 2.74× faster |
| sin | 1,024 elements | 5,985.0 | 2,183.5 | 2.74× faster |
| column stack | 3 elements | 1,865.0 | 679.5 | 2.74× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,601.0 | 2,400.0 | 2.75× faster |
| argmax | 1,024 elements | 1,575.5 | 571.5 | 2.76× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| integer floor divide | 1,024 elements, int64 | 7,564.7 | 2,727.8 | 2.77× faster |
| reshape | 1,024 elements | 839.0 | 302.0 | 2.78× faster |
| nanmin | 1,024 elements, finite/NaN | 3,655.6 | 1,314.5 | 2.78× faster |
| arcsinh | 1,024 elements | 17,954.9 | 6,456.1 | 2.78× faster |
| transpose | 1 × 3 | 491.0 | 176.5 | 2.78× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,730.0 | 980.0 | 2.79× faster |
| operator.floordiv | 1,024 elements | 7,594.9 | 2,725.9 | 2.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,300.5 | 1,900.0 | 2.79× faster |
| around.decimals | 3 elements | 3,092.1 | 1,108.0 | 2.79× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 16,645.2 | 5,945.1 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,600.5 | 2,000.0 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,400.5 | 500.0 | 2.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,400.5 | 500.0 | 2.80× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 21,300.0 | 7,600.5 | 2.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,750.5 | 2,050.0 | 2.81× faster |
| vstack | 1,024 elements | 2,835.6 | 1,010.5 | 2.81× faster |
| transpose | 16 × 64 | 515.0 | 183.5 | 2.81× faster |
| array split | 3 elements | 8,121.7 | 2,893.6 | 2.81× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| round.decimals | 3 elements | 3,158.6 | 1,120.5 | 2.82× faster |
| Output reuse: equal | 8 × 3, float64 | 650.0 | 230.0 | 2.83× faster |
| Output reuse: greater equal | 8 × 3, float64 | 650.0 | 230.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,200.5 | 2,900.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,300.0 | 9,300.0 | 2.83× faster |
| integer true divide | 3 elements, int64 | 860.0 | 304.0 | 2.83× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 45,601.0 | 16,100.0 | 2.83× faster |
| 3D vector negation | pre-existing rows | 386.7 | 136.5 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,250.5 | 1,500.0 | 2.83× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 45,801.0 | 16,150.5 | 2.84× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D vector negation | pre-existing rows | 387.6 | 136.1 | 2.85× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,800.0 | 7,300.0 | 2.85× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,500.5 | 9,300.0 | 2.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| negative | 3 elements | 416.3 | 145.6 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,500.0 | 2.87× faster |
| count nonzero | 3 elements | 403.0 | 140.5 | 2.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,450.0 | 1,900.0 | 2.87× faster |
| Output reuse: greater | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| Array method: min | 3 elements | 618.1 | 214.8 | 2.88× faster |
| tan | 1,024 elements | 7,950.9 | 2,745.7 | 2.90× faster |
| random.rand | 3 elements | 759.5 | 262.0 | 2.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| Array method: max | 3 elements | 620.0 | 213.7 | 2.90× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 463.5 | 159.5 | 2.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 550.0 | 2.91× faster |
| integer divide | 3 elements, int64 | 869.7 | 298.7 | 2.91× faster |
| diag | 3 elements | 1,261.5 | 432.5 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 29,500.5 | 10,100.0 | 2.92× faster |
| ptp | 1,024 elements | 2,741.1 | 936.5 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| integer positive | 1,024 elements, int64 | 648.3 | 219.6 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.5 | 2,200.0 | 2.95× faster |
| eye | 2 × 2 | 1,239.5 | 418.5 | 2.96× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,150.0 | 1,400.0 | 2.96× faster |
| array equal | 1,024 elements | 2,084.0 | 702.5 | 2.97× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,320.0 | 780.0 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,750.5 | 10,000.0 | 2.98× faster |
| split | 3 elements | 9,266.7 | 3,113.6 | 2.98× faster |
| 2D vector addition | indexed row, tuple as left operand | 879.0 | 293.8 | 2.99× faster |
| array equiv | 1,024 elements | 2,888.6 | 964.5 | 2.99× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 700.0 | 3.00× faster |
| int64 | scalar 3 | 337.5 | 112.5 | 3.00× faster |
| Array method: prod | 3 elements | 815.5 | 271.5 | 3.00× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,680.1 | 890.0 | 3.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,105.4 | 9,280.1 | 3.03× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,350.0 | 3.04× faster |
| 3D vector addition | indexed row, tuple as left operand | 909.5 | 299.4 | 3.04× faster |
| reshape | 3 elements | 845.5 | 278.0 | 3.04× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 750.0 | 3.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,550.0 | 1,800.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| isneginf | 1,024 elements | 1,995.5 | 645.0 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,550.0 | 500.0 | 3.10× faster |
| integer operator.positive | 1,024 elements, int64 | 660.0 | 212.8 | 3.10× faster |
| fliplr | 1,024 elements | 436.5 | 140.5 | 3.11× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,875.1 | 3,170.1 | 3.12× faster |
| diag | 32 elements | 1,618.0 | 519.0 | 3.12× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| fliplr | 3 elements | 436.5 | 139.5 | 3.13× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| interp | 3 elements | 928.0 | 296.0 | 3.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,200.0 | 700.0 | 3.14× faster |
| rad2deg | 1,024 elements | 1,667.8 | 529.2 | 3.15× faster |
| degrees | 1,024 elements | 1,690.0 | 535.9 | 3.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,850.0 | 8,800.0 | 3.16× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| array equiv | 3 elements | 2,178.0 | 687.0 | 3.17× faster |
| Arguments: index range | 512 × 3, float64 | 26,670.3 | 8,410.1 | 3.17× faster |
| cos | 1,024 elements | 6,859.7 | 2,162.3 | 3.17× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 668.1 | 210.5 | 3.17× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: positive | 512 × 3, float64 | 1,050.0 | 330.0 | 3.18× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,010.0 | 630.0 | 3.19× faster |
| Output reuse: clip | 8 × 3, float64 | 2,330.0 | 730.0 | 3.19× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| sort | 3 elements, non-monotonic | 960.0 | 300.0 | 3.20× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,240.0 | 1,010.0 | 3.21× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,850.0 | 3.24× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| in-place bitwise and | 1,024 elements | 1,300.0 | 400.0 | 3.25× faster |
| in-place bitwise or | 1,024 elements | 1,300.0 | 400.0 | 3.25× faster |
| in-place left shift | 1,024 elements | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,300.5 | 400.0 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,550.5 | 1,700.0 | 3.27× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,770.1 | 1,460.0 | 3.27× faster |
| integer operator.true divide | 3 elements, int64 | 929.4 | 284.0 | 3.27× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 852.9 | 257.7 | 3.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,650.0 | 1,100.0 | 3.32× faster |
| int64 | scalar 1,024 | 374.0 | 112.5 | 3.32× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 450.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,420.1 | 1,025.0 | 3.34× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,209.4 | 9,929.4 | 3.34× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,150.5 | 8,400.0 | 3.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,700.0 | 1,700.0 | 3.35× faster |
| intp | scalar 3 | 376.0 | 112.0 | 3.36× faster |
| Arguments: stack dtype | 8 × 3, float64 | 3,630.0 | 1,080.0 | 3.36× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,900.5 | 8,000.5 | 3.36× faster |
| argmin | 1,024 elements | 1,510.5 | 448.0 | 3.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,400.5 | 1,600.0 | 3.38× faster |
| intp | scalar 1,024 | 379.0 | 112.0 | 3.38× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 876.3 | 258.8 | 3.39× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| Array method: any | 3 elements | 1,427.5 | 421.0 | 3.39× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 880.3 | 259.0 | 3.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,500.0 | 3.40× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,330.0 | 390.0 | 3.41× faster |
| eye | 32 × 32 | 1,659.5 | 486.5 | 3.41× faster |
| distance | 1,024 elements | 2,735.5 | 801.8 | 3.41× faster |
| Output reuse: stack | 8 × 3, float64 | 2,900.1 | 850.0 | 3.41× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,810.0 | 530.0 | 3.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,150.5 | 1,800.0 | 3.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,450.0 | 1,300.0 | 3.42× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,400.0 | 3.43× faster |
| Array protocol: iter | 3 int64 elements | 720.7 | 210.1 | 3.43× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 6,910.1 | 2,010.0 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,851.0 | 4,000.0 | 3.46× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 891.5 | 257.3 | 3.46× faster |
| Array protocol: iter | 1,024 int64 elements | 33,842.4 | 9,752.5 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,550.0 | 3,900.0 | 3.47× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 909.8 | 261.8 | 3.48× faster |
| count nonzero | 1,024 elements | 901.0 | 259.0 | 3.48× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 907.0 | 260.5 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,900.5 | 3,700.0 | 3.49× faster |
| interp.unordered | 3 elements | 1,210.5 | 346.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,600.0 | 3,600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 600.0 | 3.50× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 400.0 | 3.50× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 400.0 | 3.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 400.0 | 3.50× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,960.0 | 560.0 | 3.50× faster |
| isposinf | 1,024 elements | 2,463.1 | 703.0 | 3.50× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,685.0 | 480.0 | 3.51× faster |
| variable-count repeat | 512 elements, int64, contiguous | 13,350.0 | 3,800.0 | 3.51× faster |
| searchsorted | 1,024 elements | 13,319.3 | 3,785.1 | 3.52× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,340.0 | 380.1 | 3.53× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,600.1 | 1,020.0 | 3.53× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,100.0 | 1,160.1 | 3.53× faster |
| stack | 1,024 elements | 3,164.1 | 894.6 | 3.54× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,245.0 | 1,200.0 | 3.54× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,510.0 | 990.0 | 3.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,650.5 | 4,100.0 | 3.57× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,790.0 | 500.0 | 3.58× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,050.5 | 3,900.0 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,000.5 | 3,600.0 | 3.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,100.0 | 3,900.0 | 3.62× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,100.0 | 3,900.0 | 3.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,450.0 | 950.0 | 3.63× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,000.0 | 550.0 | 3.64× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,601.0 | 4,000.0 | 3.65× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,755.0 | 480.0 | 3.66× faster |
| Arguments: searchsorted right | 512 elements | 1,280.0 | 350.0 | 3.66× faster |
| outer | 1,024 elements | 10,936.2 | 2,988.6 | 3.66× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,460.0 | 940.0 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,900.0 | 3,500.0 | 3.69× faster |
| frombuffer.offset | 3 elements | 657.0 | 178.0 | 3.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,100.1 | 1,110.0 | 3.69× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,330.0 | 360.0 | 3.69× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| trace | 32 × 32 | 1,411.5 | 381.0 | 3.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,450.5 | 3,900.0 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,200.0 | 4,100.0 | 3.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,350.0 | 900.0 | 3.72× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,230.1 | 330.0 | 3.73× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,470.0 | 660.0 | 3.74× faster |
| frombuffer.offset | 1,024 elements | 685.0 | 183.0 | 3.74× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 879.2 | 234.7 | 3.75× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,800.0 | 3,400.0 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,700.5 | 3,900.0 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,400.0 | 3,800.0 | 3.79× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,450.0 | 910.0 | 3.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,600.0 | 2,000.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,200.0 | 4,000.0 | 3.80× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,255.0 | 330.0 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,750.5 | 3,350.5 | 3.81× faster |
| matmul | 3 elements | 843.4 | 221.5 | 3.81× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,900.0 | 3,900.0 | 3.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,000.0 | 3,400.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,150.0 | 3,700.0 | 3.82× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 862.5 | 225.1 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,600.0 | 1,200.0 | 3.83× faster |
| trace | 1 × 3 | 1,449.5 | 378.0 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,450.0 | 3,500.0 | 3.84× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,700.0 | 3,300.0 | 3.85× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,565.1 | 665.0 | 3.86× faster |
| array equal | 3 elements | 1,653.0 | 428.5 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,051.0 | 3,900.0 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,400.0 | 3,200.0 | 3.88× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,630.1 | 2,225.0 | 3.88× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 970.0 | 250.0 | 3.88× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,785.1 | 2,260.1 | 3.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D vector addition | indexed row, tuple as right operand | 889.1 | 227.9 | 3.90× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 872.5 | 223.5 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| Output reuse: radians | 512 × 3, float64 | 2,315.1 | 590.0 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,100.0 | 4,100.0 | 3.93× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,170.0 | 1,060.0 | 3.93× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 894.1 | 227.0 | 3.94× faster |
| diff | 1,024 elements | 3,340.6 | 846.0 | 3.95× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 896.5 | 226.9 | 3.95× faster |
| ravel multi index | 3 elements | 1,023.0 | 258.5 | 3.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,150.0 | 1,300.0 | 3.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,850.5 | 4,000.0 | 3.96× faster |
| rollaxis | 1 × 3 | 806.0 | 203.0 | 3.97× faster |
| amax | 1,024 elements | 1,890.3 | 475.8 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,300.0 | 4,100.0 | 3.98× faster |
| Array method: sum | 3 elements | 606.5 | 152.5 | 3.98× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,800.0 | 700.0 | 4.00× faster |
| Array method: any | 1,024 elements | 1,758.5 | 438.5 | 4.01× faster |
| stack | 3 elements | 2,304.3 | 574.4 | 4.01× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 913.0 | 227.2 | 4.02× faster |
| 3D vector addition | indexed row, tuple as right operand | 924.7 | 230.1 | 4.02× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,100.0 | 3,500.0 | 4.03× faster |
| broadcast shapes | 3 elements | 1,373.0 | 339.0 | 4.05× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,700.5 | 1,900.0 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,200.0 | 3,500.0 | 4.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,000.5 | 3,200.0 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,200.0 | 3,000.0 | 4.07× faster |
| broadcast arrays | 3 elements | 1,583.0 | 389.0 | 4.07× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| determinant | 32 × 32 | 10,030.5 | 2,459.3 | 4.08× faster |
| Arguments: index range | 8 × 3, float64 | 2,940.0 | 720.0 | 4.08× faster |
| broadcast arrays | 1,024 elements | 1,597.0 | 391.0 | 4.08× faster |
| broadcast shapes | 1,024 elements | 1,390.0 | 340.0 | 4.09× faster |
| cumsum | 1,024 elements | 4,354.6 | 1,062.5 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,350.5 | 3,500.0 | 4.10× faster |
| full | 1,024 elements | 1,164.0 | 283.0 | 4.11× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,560.1 | 860.1 | 4.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 692.5 | 166.9 | 4.15× faster |
| all | 1,024 elements | 2,590.8 | 624.2 | 4.15× faster |
| flatnonzero | 3 elements | 1,416.0 | 341.0 | 4.15× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 1,300.0 | 4.15× faster |
| linalg.det | 32 × 32 | 10,073.1 | 2,419.0 | 4.16× faster |
| moveaxis | 1 × 3 | 3,522.6 | 845.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,970.0 | 470.0 | 4.19× faster |
| linspace: dtype=int64 | 512 samples | 8,320.1 | 1,975.0 | 4.21× faster |
| where | 3 elements | 843.7 | 200.2 | 4.21× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,950.5 | 700.0 | 4.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,300.0 | 4.23× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,765.4 | 7,035.1 | 4.23× faster |
| moveaxis | 16 × 64 | 3,465.1 | 818.0 | 4.24× faster |
| full like | 1,024 elements | 1,335.0 | 314.5 | 4.24× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 721.1 | 169.8 | 4.25× faster |
| 2D vector subtraction | existing row, tuple as right operand | 703.7 | 164.8 | 4.27× faster |
| integer operator.matmul | 3 elements, int64 | 790.1 | 184.7 | 4.28× faster |
| positive | 1,024 elements | 888.1 | 207.6 | 4.28× faster |
| 2D vector addition | existing row, tuple as left operand | 715.0 | 167.1 | 4.28× faster |
| 2D vector subtraction | existing row, tuple as left operand | 713.4 | 166.7 | 4.28× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.5 | 700.0 | 4.29× faster |
| full | 3 elements | 755.5 | 176.0 | 4.29× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 715.1 | 166.5 | 4.29× faster |
| interp.unordered | 1,024 elements | 53,872.7 | 12,502.3 | 4.31× faster |
| hstack | 1,024 elements | 2,293.0 | 531.2 | 4.32× faster |
| diff | 3 elements | 2,535.1 | 586.0 | 4.33× faster |
| 3D vector subtraction | existing row, tuple as left operand | 740.5 | 170.9 | 4.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| vecdot | 3 elements | 715.0 | 165.0 | 4.33× faster |
| 2D vector addition | existing row, tuple as right operand | 711.9 | 163.8 | 4.35× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,095.1 | 2,090.0 | 4.35× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,050.5 | 700.0 | 4.36× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 741.0 | 169.9 | 4.36× faster |
| ix  | 1,024 elements | 3,019.0 | 691.8 | 4.36× faster |
| 3D vector addition | existing row, tuple as left operand | 744.5 | 170.5 | 4.37× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,215.1 | 1,420.0 | 4.38× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,000.0 | 4.40× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 723.3 | 164.2 | 4.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,070.2 | 2,280.0 | 4.42× faster |
| 3D vector addition | existing row, tuple as right operand | 742.3 | 167.8 | 4.42× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.5 | 700.0 | 4.43× faster |
| Output reuse: sum | 512 × 3, float64 | 8,660.1 | 1,945.0 | 4.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,020.0 | 900.0 | 4.47× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 745.5 | 166.8 | 4.47× faster |
| 3D vector subtraction | existing row, tuple as right operand | 751.5 | 168.1 | 4.47× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,295.0 | 735.0 | 4.48× faster |
| amin | 1,024 elements | 1,884.4 | 419.7 | 4.49× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,315.1 | 515.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,780.0 | 840.0 | 4.50× faster |
| identity | 32 × 32 | 2,302.5 | 511.0 | 4.51× faster |
| Arguments: std ddof | 512 × 3, float64 | 28,970.4 | 6,350.1 | 4.56× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,880.1 | 850.0 | 4.56× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,500.0 | 1,200.0 | 4.58× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,080.0 | 890.0 | 4.58× faster |
| ix  | 3 elements | 3,019.7 | 657.6 | 4.59× faster |
| identity | 2 × 2 | 1,888.0 | 411.0 | 4.59× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,000.0 | 4.60× faster |
| rollaxis | 16 × 64 | 954.0 | 207.0 | 4.61× faster |
| unique: return counts | 512 elements | 14,540.2 | 3,150.0 | 4.62× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,510.0 | 760.0 | 4.62× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,545.4 | 6,140.1 | 4.65× faster |
| indices | 32 × 32 | 3,846.6 | 826.5 | 4.65× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,800.0 | 600.5 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,150.1 | 2,170.0 | 4.68× faster |
| Output reuse: std | 512 × 3, float64 | 29,420.4 | 6,285.1 | 4.68× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,000.0 | 4.70× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,150.0 | 670.0 | 4.70× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,140.0 | 455.0 | 4.70× faster |
| take | 3 elements | 1,245.5 | 264.5 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,300.0 | 700.0 | 4.71× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,660.1 | 1,830.1 | 4.73× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,225.0 | 470.0 | 4.73× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,840.0 | 810.0 | 4.74× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,990.0 | 630.0 | 4.75× faster |
| zeros like: dtype=bool | 8 elements | 1,190.0 | 250.0 | 4.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,430.0 | 720.0 | 4.76× faster |
| Arguments: searchsorted right | 8 elements | 1,250.0 | 260.0 | 4.81× faster |
| ones | 1,024 elements | 1,276.7 | 265.1 | 4.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,300.5 | 1,100.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,470.0 | 510.0 | 4.84× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,475.1 | 510.0 | 4.85× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,885.0 | 800.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,800.0 | 5,100.0 | 4.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,400.0 | 900.0 | 4.89× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,455.0 | 705.0 | 4.90× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.5 | 1,200.0 | 4.92× faster |
| inner | 3 elements | 801.5 | 163.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 650.5 | 4.92× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 650.5 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| radians | 1,024 elements | 1,688.8 | 342.5 | 4.93× faster |
| cross | 1,024 × 3 | 28,231.9 | 5,713.3 | 4.94× faster |
| 2D vector cross product | pre-existing rows | 492.3 | 99.6 | 4.94× faster |
| Output reuse: var | 512 × 3, float64 | 28,315.4 | 5,720.0 | 4.95× faster |
| deg2rad | 1,024 elements | 1,678.0 | 338.6 | 4.96× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 805.1 | 162.4 | 4.96× faster |
| expand dims | 1,024 elements | 2,055.0 | 414.5 | 4.96× faster |
| Arguments: unique equal nan | 512 elements | 12,995.1 | 2,610.1 | 4.98× faster |
| Arguments: array split axis | 512 × 3, float64 | 7,950.1 | 1,595.0 | 4.98× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 827.8 | 165.9 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,000.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 900.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.5 | 600.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.5 | 200.0 | 5.00× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,910.1 | 1,380.0 | 5.01× faster |
| expand dims | 3 elements | 2,010.5 | 401.0 | 5.01× faster |
| repeat | 3 elements | 1,097.5 | 217.5 | 5.05× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,550.5 | 700.0 | 5.07× faster |
| fabs | 1,024 elements | 1,786.0 | 352.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| full like | 3 elements | 1,030.0 | 202.5 | 5.09× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,000.0 | 5.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 1,000.0 | 5.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,060.2 | 2,745.1 | 5.12× faster |
| unique: return index | 512 elements | 14,100.2 | 2,750.0 | 5.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| zeros like: dtype=int | 8 elements | 1,190.0 | 230.0 | 5.17× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,850.5 | 4,800.0 | 5.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,860.4 | 5,740.0 | 5.20× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,280.1 | 630.0 | 5.21× faster |
| zeros like: dtype=float | 8 elements | 1,200.0 | 230.0 | 5.22× faster |
| Arguments: std correction | 512 × 3, float64 | 29,750.4 | 5,700.1 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 900.0 | 5.22× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,025.1 | 770.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| Arguments: var correction | 512 × 3, float64 | 28,560.3 | 5,455.1 | 5.24× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,050.0 | 200.0 | 5.25× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,310.0 | 630.1 | 5.25× faster |
| Output reuse: nanmax | 512 × 3, float64 | 18,995.3 | 3,610.0 | 5.26× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 550.0 | 5.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| zeros like: dtype=bool | 512 elements | 1,325.1 | 250.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| broadcast to | 1,024 elements | 2,871.6 | 539.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,725.4 | 5,370.1 | 5.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| Array method: all | 3 elements | 1,175.3 | 218.2 | 5.39× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,150.1 | 580.0 | 5.43× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.5 | 1,100.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,550.0 | 1,200.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,550.0 | 1,200.0 | 5.46× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: array split axis | 8 × 3, float64 | 7,705.1 | 1,400.0 | 5.50× faster |
| operator.matmul | 3 elements | 790.5 | 143.0 | 5.53× faster |
| array | 1,024 elements | 26,959.4 | 4,870.6 | 5.54× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 22,150.5 | 4,001.0 | 5.54× faster |
| broadcast to | 3 elements | 2,855.6 | 515.5 | 5.54× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,800.0 | 1,400.0 | 5.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| outer | 3 elements | 2,035.0 | 364.0 | 5.59× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| Array method: mean | 1,024 elements | 3,293.1 | 581.5 | 5.66× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 2,720.0 | 480.0 | 5.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.5 | 900.0 | 5.67× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,675.0 | 295.1 | 5.68× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,145.1 | 1,080.0 | 5.69× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,000.0 | 5.70× faster |
| Output reuse: nanmin | 512 × 3, float64 | 18,915.2 | 3,315.1 | 5.71× faster |
| Output reuse: mean | 512 × 3, float64 | 11,855.2 | 2,070.0 | 5.73× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 1,100.0 | 5.73× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,725.0 | 300.0 | 5.75× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,720.0 | 820.0 | 5.76× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,325.0 | 230.0 | 5.76× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,610.0 | 800.0 | 5.76× faster |
| meshgrid | two 32-element vectors | 16,995.9 | 2,941.1 | 5.78× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,800.5 | 1,000.0 | 5.80× faster |
| zeros like: dtype=int | 512 elements | 1,510.0 | 260.0 | 5.81× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 61,680.8 | 10,570.2 | 5.84× faster |
| Output reuse: prod | 512 × 3, float64 | 8,290.1 | 1,420.0 | 5.84× faster |
| ones like | 1,024 elements | 1,787.5 | 306.0 | 5.84× faster |
| zeros like: dtype=float | 512 elements | 1,525.0 | 260.0 | 5.87× faster |
| ravel multi index | 1,024 elements | 4,681.1 | 798.0 | 5.87× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 62,240.8 | 10,605.1 | 5.87× faster |
| 3D vector dot product | pre-existing rows | 574.2 | 97.8 | 5.87× faster |
| dot | 3 elements | 614.9 | 104.4 | 5.89× faster |
| 2D vector dot product | pre-existing rows | 572.8 | 97.1 | 5.90× faster |
| clip | 1,024 elements | 2,981.2 | 503.6 | 5.92× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 54,805.7 | 9,255.1 | 5.92× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,295.1 | 1,060.0 | 5.94× faster |
| ptp | 3 elements | 2,101.5 | 352.5 | 5.96× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,275.1 | 1,220.0 | 5.96× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.5 | 1,000.0 | 6.00× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 56,165.7 | 9,300.1 | 6.04× faster |
| Output reuse: ptp | 512 × 3, float64 | 33,915.5 | 5,585.0 | 6.07× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,100.0 | 6.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| Array protocol: contains | 1,024 int64 elements | 2,083.4 | 340.2 | 6.12× faster |
| random.uniform | 3 elements | 1,973.0 | 322.0 | 6.13× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 21,500.0 | 3,500.0 | 6.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 450.0 | 6.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,910.0 | 780.0 | 6.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| argmax | 3 elements | 1,311.0 | 207.5 | 6.32× faster |
| sum | 1,024 elements | 2,050.4 | 323.9 | 6.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,550.5 | 700.0 | 6.50× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,880.1 | 750.0 | 6.51× faster |
| linspace: dtype=float64 | 512 samples | 6,625.0 | 1,010.0 | 6.56× faster |
| Array method: mean | 3 elements | 2,837.1 | 430.0 | 6.60× faster |
| squared length | 3 elements | 660.9 | 99.9 | 6.62× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,665.0 | 250.0 | 6.66× faster |
| ones | 3 elements | 927.9 | 139.1 | 6.67× faster |
| Output reuse: sum | 8 × 3, float64 | 2,140.0 | 320.0 | 6.69× faster |
| 3D vector squared length | pre-existing rows | 632.4 | 94.5 | 6.69× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,885.1 | 1,025.0 | 6.72× faster |
| meshgrid | two 3-element vectors | 15,285.3 | 2,275.0 | 6.72× faster |
| linspace: dtype=bool | 512 samples | 7,400.1 | 1,100.1 | 6.73× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,840.0 | 420.0 | 6.76× faster |
| Arguments: interp period | 8 elements | 10,530.2 | 1,540.0 | 6.84× faster |
| 2D vector squared length | pre-existing rows | 640.2 | 93.5 | 6.85× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,860.0 | 270.0 | 6.89× faster |
| around | 3 elements | 1,394.5 | 201.5 | 6.92× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,940.1 | 710.0 | 6.96× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,575.2 | 1,950.0 | 6.96× faster |
| Output reuse: amax | 512 × 3, float64 | 17,690.2 | 2,535.0 | 6.98× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 3,490.1 | 500.0 | 6.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,500.0 | 500.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| argmin | 3 elements | 1,354.0 | 192.5 | 7.03× faster |
| Output reuse: prod | 8 × 3, float64 | 2,120.0 | 300.0 | 7.07× faster |
| Output reuse: amin | 8 × 3, float64 | 2,360.1 | 330.0 | 7.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,300.0 | 600.0 | 7.17× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,650.0 | 230.0 | 7.17× faster |
| searchsorted | 3 elements | 1,173.0 | 163.0 | 7.20× faster |
| argwhere | 1,024 elements | 6,059.9 | 837.6 | 7.23× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| ones like | 3 elements | 1,481.5 | 203.0 | 7.30× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,350.0 | 320.0 | 7.34× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,510.1 | 750.0 | 7.35× faster |
| argsort | 3 elements, non-monotonic | 1,585.0 | 214.0 | 7.41× faster |
| diagflat | 32 elements | 4,658.6 | 628.5 | 7.41× faster |
| isneginf | 3 elements | 1,406.0 | 189.5 | 7.42× faster |
| Output reuse: amin | 512 × 3, float64 | 17,805.2 | 2,390.0 | 7.45× faster |
| hstack | 3 elements | 1,673.5 | 224.4 | 7.46× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,500.0 | 600.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: any | 8 × 3, float64 | 2,330.0 | 310.0 | 7.52× faster |
| Output reuse: all | 8 × 3, float64 | 2,180.1 | 290.0 | 7.52× faster |
| zeros like | 3 elements | 1,071.6 | 141.6 | 7.57× faster |
| zeros like | 1,024 elements | 1,461.9 | 192.7 | 7.59× faster |
| Output reuse: amax | 8 × 3, float64 | 2,430.0 | 320.0 | 7.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,400.0 | 1,500.0 | 7.60× faster |
| std | 1,024 elements | 13,377.8 | 1,759.0 | 7.61× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,700.0 | 1,800.0 | 7.61× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,680.0 | 480.1 | 7.67× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,550.1 | 720.0 | 7.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| prod | 3 elements | 1,551.0 | 200.0 | 7.75× faster |
| linspace: endpoint=False | 512 samples | 5,460.1 | 700.0 | 7.80× faster |
| linspace: dtype=int64 | 8 samples | 6,670.0 | 840.0 | 7.94× faster |
| linspace: retstep=True | 512 samples | 6,060.0 | 760.0 | 7.97× faster |
| interp.periodic | 3 elements | 10,567.2 | 1,321.5 | 8.00× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,350.1 | 1,290.1 | 8.02× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,930.1 | 1,110.0 | 8.05× faster |
| indices | 2 × 2 | 2,686.1 | 331.0 | 8.12× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,280.4 | 3,360.1 | 8.12× faster |
| Arguments: unique options | 512 elements | 33,380.5 | 4,070.1 | 8.20× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,570.0 | 670.0 | 8.31× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,401.0 | 1,600.0 | 8.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,450.0 | 1,600.0 | 8.41× faster |
| diagflat | 3 elements | 4,498.6 | 532.5 | 8.45× faster |
| Array protocol: repr | 1,024 int64 elements | 43,648.6 | 5,157.8 | 8.46× faster |
| unique: return index | 8 elements | 5,435.1 | 630.0 | 8.63× faster |
| isclose | 1,024 elements | 21,058.5 | 2,438.6 | 8.64× faster |
| cumsum | 3 elements | 1,863.0 | 215.0 | 8.67× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,920.0 | 220.0 | 8.73× faster |
| linspace | 1,024 elements | 7,332.5 | 837.6 | 8.75× faster |
| round | 3 elements | 1,350.3 | 153.9 | 8.77× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,635.1 | 640.0 | 8.80× faster |
| isposinf | 3 elements | 1,745.5 | 192.5 | 9.07× faster |
| tile | 1,024 elements | 4,305.1 | 474.5 | 9.07× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,670.4 | 3,680.0 | 9.15× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,245.0 | 245.0 | 9.16× faster |
| any | 3 elements | 2,170.0 | 235.0 | 9.23× faster |
| mean | 1,024 elements | 3,728.1 | 401.5 | 9.29× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,245.1 | 240.0 | 9.35× faster |
| clip | 3 elements | 2,305.6 | 237.8 | 9.70× faster |
| linspace: retstep=True | 8 samples | 5,285.1 | 540.0 | 9.79× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,300.0 | 235.0 | 9.79× faster |
| linspace: dtype=float64 | 8 samples | 5,800.0 | 590.0 | 9.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 13,800.0 | 1,400.0 | 9.86× faster |
| linspace: endpoint=False | 8 samples | 4,590.0 | 460.0 | 9.98× faster |
| linspace: dtype=bool | 8 samples | 6,290.1 | 630.1 | 9.98× faster |
| squared distance | 3 elements | 1,102.0 | 110.2 | 10.00× faster |
| cumprod | 3 elements | 1,763.3 | 173.4 | 10.17× faster |
| nansum | 1,024 elements, finite/NaN | 7,946.2 | 776.0 | 10.24× faster |
| 2D vector squared distance | pre-existing rows | 1,046.6 | 101.8 | 10.28× faster |
| 3D vector squared distance | pre-existing rows | 1,082.3 | 105.1 | 10.30× faster |
| amax | 3 elements | 1,584.7 | 153.7 | 10.31× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,580.1 | 250.0 | 10.32× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,850.5 | 2,600.5 | 10.33× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,525.1 | 340.0 | 10.37× faster |
| Output reuse: all | 512 × 3, float64 | 8,250.1 | 795.0 | 10.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 13,500.0 | 1,300.0 | 10.38× faster |
| amin | 3 elements | 1,737.2 | 166.5 | 10.43× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,470.1 | 330.0 | 10.52× faster |
| determinant | 3 × 3 | 3,022.2 | 286.9 | 10.53× faster |
| sum | 3 elements | 1,655.5 | 157.0 | 10.54× faster |
| linalg.det | 3 × 3 | 3,059.7 | 286.3 | 10.69× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 53,125.6 | 4,945.1 | 10.74× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,250.5 | 2,600.0 | 10.87× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 53,555.7 | 4,920.1 | 10.89× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,530.7 | 5,080.1 | 11.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,550.5 | 1,200.0 | 11.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,600.0 | 1,200.0 | 11.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 56,935.8 | 5,020.1 | 11.34× faster |
| any | 1,024 elements | 2,603.6 | 229.5 | 11.34× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 25,340.3 | 2,230.0 | 11.36× faster |
| allclose | 1,024 elements | 23,631.5 | 2,075.6 | 11.39× faster |
| Output reuse: any | 512 × 3, float64 | 7,505.1 | 655.1 | 11.46× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 13,800.0 | 1,200.0 | 11.50× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 66,535.8 | 5,750.1 | 11.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,900.0 | 1,200.0 | 11.58× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,620.7 | 4,970.0 | 11.59× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 25,565.3 | 2,200.0 | 11.62× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 57,475.7 | 4,940.1 | 11.63× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,460.0 | 380.0 | 11.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,700.0 | 1,150.0 | 11.91× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,010.0 | 250.0 | 12.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,600.5 | 1,200.0 | 12.17× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,510.0 | 370.0 | 12.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,700.0 | 1,200.0 | 12.25× faster |
| linalg.norm | 3 elements | 1,431.1 | 115.9 | 12.35× faster |
| mean | 3 elements | 3,173.1 | 254.0 | 12.49× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,495.8 | 5,000.1 | 12.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,000.0 | 1,200.0 | 12.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,000.0 | 1,200.0 | 12.50× faster |
| distance | 3 elements | 2,018.7 | 158.1 | 12.77× faster |
| 3D vector distance | pre-existing rows | 1,924.3 | 150.7 | 12.77× faster |
| 3D vector length (norm) | pre-existing rows | 1,412.0 | 109.6 | 12.88× faster |
| 2D vector distance | pre-existing rows | 1,928.4 | 147.1 | 13.11× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 450.0 | 13.11× faster |
| 2D vector length (norm) | pre-existing rows | 1,439.6 | 108.9 | 13.22× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,710.0 | 280.0 | 13.25× faster |
| all | 3 elements | 2,117.7 | 158.4 | 13.37× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 3,765.1 | 280.0 | 13.45× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 20,730.2 | 1,490.0 | 13.91× faster |
| nansum | 3 elements, finite/NaN | 4,761.6 | 337.5 | 14.11× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,120.0 | 220.0 | 14.18× faster |
| unravel index | 1,024 elements | 14,354.8 | 1,001.0 | 14.34× faster |
| Output reuse: mean | 8 × 3, float64 | 4,830.1 | 330.0 | 14.64× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 49,230.6 | 3,350.1 | 14.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,100.5 | 1,000.0 | 15.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,150.5 | 1,000.0 | 15.15× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,710.1 | 240.0 | 15.46× faster |
| normalize | 3 elements | 2,240.9 | 143.2 | 15.65× faster |
| argwhere | 3 elements | 2,763.4 | 174.0 | 15.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,500.0 | 900.0 | 16.11× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 330,649.4 | 20,460.2 | 16.16× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,100.0 | 800.0 | 16.38× faster |
| 3D vector normalization | pre-existing rows | 2,247.6 | 137.1 | 16.39× faster |
| nanmin | 3 elements, finite/NaN | 3,056.6 | 186.0 | 16.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,500.0 | 1,000.0 | 16.50× faster |
| 2D vector normalization | pre-existing rows | 2,216.4 | 133.9 | 16.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,300.5 | 800.0 | 16.63× faster |
| Output reuse: var | 8 × 3, float64 | 10,830.1 | 650.1 | 16.66× faster |
| roll | 1,024 elements | 9,387.2 | 560.5 | 16.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,800.5 | 1,000.0 | 16.80× faster |
| tile | 3 elements | 3,746.1 | 217.5 | 17.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,800.0 | 800.0 | 17.25× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,750.0 | 330.0 | 17.42× faster |
| nanmax | 3 elements, finite/NaN | 3,216.6 | 183.5 | 17.53× faster |
| Output reuse: std | 8 × 3, float64 | 11,240.2 | 640.0 | 17.56× faster |
| Array protocol: contains | 3 int64 elements | 1,651.2 | 93.7 | 17.62× faster |
| linspace | 3 elements | 5,249.1 | 289.9 | 18.11× faster |
| unique: axis=0, return counts | 512 × 2 | 218,842.7 | 11,560.1 | 18.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,600.0 | 650.0 | 19.38× faster |
| Arguments: var correction | 8 × 3, float64 | 10,860.2 | 560.0 | 19.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,000.0 | 600.0 | 20.00× faster |
| roll | 3 elements | 8,647.7 | 427.5 | 20.23× faster |
| unique: axis=0, return index | 512 × 2 | 231,457.9 | 11,380.2 | 20.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,400.5 | 600.0 | 20.67× faster |
| linspace: array endpoints, axis=1 | 8 samples | 19,480.2 | 940.0 | 20.72× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,030.2 | 530.0 | 20.81× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 253,223.2 | 11,970.1 | 21.15× faster |
| Arguments: std correction | 8 × 3, float64 | 11,425.2 | 540.0 | 21.16× faster |
| random.randint | 3 elements | 6,678.7 | 315.0 | 21.20× faster |
| mean method: out | 512 × 4 × 3, float64 | 55,660.7 | 2,600.0 | 21.41× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 55,695.7 | 2,550.0 | 21.84× faster |
| mean function: out | 512 × 4 × 3, float64 | 55,905.7 | 2,530.0 | 22.10× faster |
| unique: return counts | 8 elements | 11,095.1 | 500.0 | 22.19× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 56,000.7 | 2,520.1 | 22.22× faster |
| Arguments: var dtype | 8 × 3, float64 | 12,265.1 | 550.0 | 22.30× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,540.2 | 510.0 | 22.63× faster |
| sum function: out | 512 × 4 × 3, float64 | 52,285.6 | 2,250.0 | 23.24× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,800.2 | 530.0 | 24.15× faster |
| Arguments: index memoryview | 8 × 3, float64 | 5,440.1 | 210.0 | 25.91× faster |
| unique: return index, return counts, return inverse | 8 elements | 21,295.3 | 810.0 | 26.29× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,900.0 | 600.0 | 26.50× faster |
| Arguments: unique options | 8 elements | 21,485.3 | 810.0 | 26.53× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,050.5 | 600.0 | 26.75× faster |
| sum method: out | 512 × 4 × 3, float64 | 51,480.7 | 1,870.1 | 27.53× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 51,135.6 | 1,840.0 | 27.79× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,650.5 | 500.0 | 29.30× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 52,565.6 | 1,790.1 | 29.36× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,700.5 | 500.0 | 29.40× faster |
| unique | 3 elements | 9,300.0 | 312.2 | 29.79× faster |
| isclose | 3 elements | 16,820.9 | 522.5 | 32.19× faster |
| Arguments: unique equal nan | 8 elements | 19,390.3 | 590.0 | 32.86× faster |
| std | 3 elements | 11,193.8 | 320.0 | 34.98× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 28,450.5 | 800.0 | 35.56× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 54,250.7 | 940.0 | 57.71× faster |
| allclose | 3 elements | 19,407.4 | 329.5 | 58.90× faster |
| unique: axis=0, return index | 8 × 2 | 44,145.5 | 690.0 | 63.98× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 63,215.8 | 910.0 | 69.47× faster |
| unique: axis=0, return counts | 8 × 2 | 51,525.7 | 690.0 | 74.67× faster |
| cross | 3 elements | 20,332.8 | 149.9 | 135.64× faster |
| 3D vector cross product | pre-existing rows | 20,254.2 | 145.6 | 139.11× faster |
| Array protocol: repr | 3 int64 elements | 30,677.4 | 151.7 | 202.22× faster |
| coplanar | 4 points | 27,769.6 | 73.5 | 377.82× faster |
| coplanar | 1,024 points | 1,272,238.0 | 1,511.5 | 841.71× faster |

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

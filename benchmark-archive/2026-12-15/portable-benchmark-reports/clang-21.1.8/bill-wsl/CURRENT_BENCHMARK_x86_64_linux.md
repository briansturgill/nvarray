# nvarray full benchmark (x86_64, linux)

Measured on December 15, 2026 on Bill-WSL with Clang 21.1.8. The source is the shared transcendental checkout with the two-lane atan2 loop and scalar power reuse (_probe_transcendental.c 18961406eed7, _bounded_transcendental.inc 28381067b750).

**2026-12-15 13:45 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1931/1997**
Median nvarray vs NumPy: **2.67× faster** · Average nvarray vs NumPy: **4.97× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 870.0 | 2,540.1 | 2.92× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 820.1 | 2,370.1 | 2.89× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 860.0 | 2,430.0 | 2.83× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 855.0 | 2,320.0 | 2.71× slower |
| ceil **NumPy wins** | 1,024 elements | 635.5 | 1,515.1 | 2.38× slower |
| trunc **NumPy wins** | 1,024 elements | 745.5 | 1,732.5 | 2.32× slower |
| floor **NumPy wins** | 1,024 elements | 701.9 | 1,504.0 | 2.14× slower |
| rint **NumPy wins** | 1,024 elements | 756.0 | 1,564.0 | 2.07× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,555.1 | 19,195.3 | 1.53× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,150.2 | 19,825.3 | 1.51× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,910.0 | 2,700.0 | 1.41× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,370.2 | 15,635.2 | 1.38× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 705.6 | 872.8 | 1.24× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 703.0 | 864.4 | 1.23× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 691.5 | 846.5 | 1.22× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,465.9 | 3,004.6 | 1.22× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,400.0 | 19,950.5 | 1.22× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,800.0 | 18,000.0 | 1.22× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,800.0 | 17,700.0 | 1.20× slower |
| right shift **NumPy wins** | 1,024 elements | 828.9 | 979.7 | 1.18× slower |
| log **NumPy wins** | 1,024 elements | 5,323.1 | 6,266.6 | 1.18× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 730.2 | 859.3 | 1.18× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,320.1 | 8,595.1 | 1.17× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,000.0 | 19,800.0 | 1.16× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,150.0 | 2,500.0 | 1.16× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 748.7 | 860.6 | 1.15× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,100.0 | 17,350.5 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,300.0 | 19,800.0 | 1.14× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 752.2 | 860.3 | 1.14× slower |
| log1p **NumPy wins** | 1,024 elements | 6,653.6 | 7,585.6 | 1.14× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 744.2 | 847.2 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,401.0 | 19,700.0 | 1.13× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,300.0 | 17,300.0 | 1.13× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 15,600.0 | 17,400.5 | 1.12× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 15,600.0 | 17,400.0 | 1.12× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 779.0 | 857.9 | 1.10× slower |
| 2D log1p finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,000.0 | 1,100.0 | 1.10× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 891.9 | 979.5 | 1.10× slower |
| log2 **NumPy wins** | 1,024 elements | 5,569.6 | 6,106.6 | 1.10× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,600.0 | 17,000.0 | 1.09× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 20,830.3 | 22,690.3 | 1.09× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,700.0 | 17,000.0 | 1.08× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 21,470.3 | 22,930.3 | 1.07× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 7,780.1 | 8,275.1 | 1.06× slower |
| 2D log finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 800.0 | 850.0 | 1.06× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,110.1 | 9,665.1 | 1.06× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,480.0 | 1,570.0 | 1.06× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 16,530.2 | 17,345.2 | 1.05× slower |
| expm1 **NumPy wins** | 1,024 elements | 5,393.1 | 5,622.6 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 107.0 | 111.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 107.0 | 111.5 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 109.0 | 113.5 | 1.04× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,190.2 | 10,590.1 | 1.04× slower |
| true divide **NumPy wins** | 1,024 elements | 911.0 | 932.8 | 1.02× slower |
| divide **NumPy wins** | 1,024 elements | 912.9 | 934.7 | 1.02× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 7,755.1 | 7,940.1 | 1.02× slower |
| pow **NumPy wins** | 1,024 elements | 14,297.2 | 14,524.2 | 1.02× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 641.1 | 649.2 | 1.01× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,468.6 | 6,532.1 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 112.0 | 113.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 76.9 | 77.2 | 1.00× slower |
| left shift **NumPy wins** | 1,024 elements | 700.5 | 701.7 | 1.00× slower |
| power **NumPy wins** | 1,024 elements | 14,301.2 | 14,304.2 | 1.00× slower |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 800.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,900.0 | same speed |
| Array protocol: len | 3 int64 elements | 77.9 | 77.5 | 1.01× faster |
| vecdot | 1,024 elements | 912.5 | 906.5 | 1.01× faster |
| random.rand | 1,024 elements | 6,801.1 | 6,721.6 | 1.01× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,260.0 | 2,230.1 | 1.01× faster |
| isfinite | 1,024 elements | 675.5 | 666.0 | 1.01× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,495.1 | 8,355.1 | 1.02× faster |
| Array protocol: reversed | 3 int64 elements | 411.8 | 398.8 | 1.03× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,655.1 | 4,500.1 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 133,059.3 | 128,372.2 | 1.04× faster |
| exp | 1,024 elements | 5,479.1 | 5,266.6 | 1.04× faster |
| Output reuse: isinf | 512 × 3, float64 | 770.0 | 740.0 | 1.04× faster |
| fmin.different | 1,024 elements | 760.0 | 727.5 | 1.04× faster |
| Array method: tolist | 3 elements | 206.4 | 197.0 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 113,122.5 | 107,721.5 | 1.05× faster |
| Array method: tolist | 1,024 elements | 25,002.3 | 23,797.3 | 1.05× faster |
| Arguments: asarray copy | 512 × 3, float64 | 180.0 | 170.0 | 1.06× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,310.2 | 8,780.1 | 1.06× faster |
| integer not equal | 1,024 elements, int64 | 679.1 | 636.6 | 1.07× faster |
| Output reuse: trunc | 8 × 3, float64 | 450.0 | 420.0 | 1.07× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 89,118.7 | 82,631.6 | 1.08× faster |
| arctan | 1,024 elements | 6,385.6 | 5,918.6 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 264.1 | 243.7 | 1.08× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,430.0 | 1,310.0 | 1.09× faster |
| Output reuse: log1p | 8 × 3, float64 | 580.0 | 530.0 | 1.09× faster |
| fmin | 1,024 elements | 873.0 | 797.0 | 1.10× faster |
| random.uniform | 1,024 elements | 7,935.6 | 7,234.1 | 1.10× faster |
| Array method: tolist.rows | 3 × 3 float64 | 317.5 | 289.0 | 1.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,100.0 | 2,800.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 109,868.0 | 98,598.3 | 1.11× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,895.1 | 5,290.0 | 1.11× faster |
| Output reuse: degrees | 8 × 3, float64 | 480.0 | 430.0 | 1.12× faster |
| Arguments: array copy | 512 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| logical not | 1,024 elements | 1,080.8 | 961.1 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| fmax | 1,024 elements | 881.0 | 781.5 | 1.13× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,410.1 | 1,250.0 | 1.13× faster |
| operator.left shift | 1,024 elements | 801.5 | 706.8 | 1.13× faster |
| integer operator.equal | 1,024 elements, int64 | 731.1 | 643.7 | 1.14× faster |
| integer operator.not equal | 1,024 elements, int64 | 721.0 | 634.3 | 1.14× faster |
| divmod | 1,024 elements | 9,081.5 | 7,989.1 | 1.14× faster |
| Array method: tobytes | 3 elements | 153.3 | 134.5 | 1.14× faster |
| Array method: transpose | 3 elements | 315.0 | 276.0 | 1.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,200.0 | 2,800.0 | 1.14× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,400.0 | 1,215.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 315.0 | 272.5 | 1.16× faster |
| Output reuse: log | 8 × 3, float64 | 550.0 | 475.0 | 1.16× faster |
| bincount | 1,024 elements | 1,334.5 | 1,152.5 | 1.16× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 1,200.0 | 1.17× faster |
| Output reuse: less | 512 × 3, float64 | 900.0 | 770.0 | 1.17× faster |
| Output reuse: less equal | 512 × 3, float64 | 900.0 | 770.0 | 1.17× faster |
| interp | 1,024 elements | 6,652.6 | 5,668.6 | 1.17× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,550.0 | 3,875.0 | 1.17× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 850.0 | 1.18× faster |
| Arguments: astype copy | 512 × 3, float64 | 200.0 | 170.0 | 1.18× faster |
| Output reuse: not equal | 512 × 3, float64 | 930.0 | 785.0 | 1.18× faster |
| Output reuse: greater equal | 512 × 3, float64 | 920.0 | 770.0 | 1.19× faster |
| Output reuse: log2 | 8 × 3, float64 | 550.0 | 460.0 | 1.20× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 3,000.0 | 1.20× faster |
| Output reuse: square | 512 × 3, float64 | 840.1 | 700.0 | 1.20× faster |
| Output reuse: arctan | 8 × 3, float64 | 560.0 | 465.0 | 1.20× faster |
| mod | 1,024 elements | 7,452.3 | 6,184.0 | 1.21× faster |
| Output reuse: equal | 512 × 3, float64 | 910.0 | 750.0 | 1.21× faster |
| Output reuse: greater | 512 × 3, float64 | 900.0 | 740.0 | 1.22× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| square | 3 elements | 398.5 | 326.0 | 1.22× faster |
| Output reuse: isnan | 512 × 3, float64 | 710.0 | 580.0 | 1.22× faster |
| remainder | 1,024 elements | 7,719.5 | 6,261.2 | 1.23× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 244.5 | 197.5 | 1.24× faster |
| Output reuse: log10 | 8 × 3, float64 | 610.0 | 490.0 | 1.24× faster |
| round.decimals | 1,024 elements | 4,610.6 | 3,701.1 | 1.25× faster |
| power | 3 elements | 467.9 | 375.3 | 1.25× faster |
| pow | 3 elements | 470.8 | 376.7 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: exp | 8 × 3, float64 | 550.0 | 440.0 | 1.25× faster |
| Array method: reshape | 1,024 elements | 259.9 | 207.8 | 1.25× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,350.1 | 3,460.0 | 1.26× faster |
| Output reuse: expm1 | 8 × 3, float64 | 560.0 | 445.0 | 1.26× faster |
| isinf | 1,024 elements | 676.5 | 537.5 | 1.26× faster |
| Output reuse: arcsin | 8 × 3, float64 | 580.0 | 460.0 | 1.26× faster |
| floor divide | 1,024 elements | 8,345.1 | 6,597.6 | 1.26× faster |
| log10 | 1,024 elements | 8,301.1 | 6,532.6 | 1.27× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,735.3 | 15,490.7 | 1.27× faster |
| Output reuse: sinh | 8 × 3, float64 | 690.0 | 540.0 | 1.28× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 550.0 | 430.0 | 1.28× faster |
| round | 1,024 elements | 2,000.3 | 1,557.7 | 1.28× faster |
| Output reuse: exp | 512 × 3, float64 | 8,885.2 | 6,905.1 | 1.29× faster |
| around.decimals | 1,024 elements | 4,701.6 | 3,635.1 | 1.29× faster |
| Output reuse: floor divide | 8 × 3, float64 | 830.0 | 640.0 | 1.30× faster |
| subtract | 1,024 elements | 690.0 | 529.5 | 1.30× faster |
| Output reuse: signbit | 512 × 3, float64 | 690.0 | 525.0 | 1.31× faster |
| around | 1,024 elements | 1,930.5 | 1,467.0 | 1.32× faster |
| Output reuse: sign | 512 × 3, float64 | 1,610.0 | 1,220.0 | 1.32× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 810.0 | 1.32× faster |
| less | 1,024 elements | 581.8 | 439.7 | 1.32× faster |
| logical and | 1,024 elements | 1,576.1 | 1,190.0 | 1.32× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,670.0 | 1,260.0 | 1.33× faster |
| remainder | 3 elements | 445.2 | 334.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,050.0 | 1.33× faster |
| Array method: ravel | 1,024 elements | 181.7 | 136.2 | 1.33× faster |
| Array method: ravel | 3 elements | 182.1 | 136.2 | 1.34× faster |
| mod | 3 elements | 445.6 | 331.6 | 1.34× faster |
| Output reuse: power | 8 × 3, float64 | 970.0 | 720.0 | 1.35× faster |
| unique | 1,024 elements | 12,235.2 | 9,064.6 | 1.35× faster |
| Output reuse: square | 8 × 3, float64 | 460.0 | 340.0 | 1.35× faster |
| isnan | 1,024 elements | 626.0 | 462.5 | 1.35× faster |
| less equal | 1,024 elements | 598.2 | 441.2 | 1.36× faster |
| logical xor | 1,024 elements | 1,553.5 | 1,138.5 | 1.36× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,595.3 | 15,090.7 | 1.36× faster |
| integer maximum | 1,024 elements, int64 | 747.6 | 547.6 | 1.37× faster |
| equal | 1,024 elements | 603.2 | 441.7 | 1.37× faster |
| add | 1,024 elements | 707.1 | 517.2 | 1.37× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,300.0 | 4,600.0 | 1.37× faster |
| Output reuse: remainder | 8 × 3, float64 | 810.0 | 590.0 | 1.37× faster |
| Output reuse: log10 | 512 × 3, float64 | 11,770.2 | 8,570.1 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,461.4 | 2,520.2 | 1.37× faster |
| not equal | 1,024 elements | 613.5 | 444.6 | 1.38× faster |
| squeeze | 1 × 3 | 351.5 | 254.5 | 1.38× faster |
| greater | 1,024 elements | 617.9 | 447.3 | 1.38× faster |
| multiply | 1,024 elements | 757.4 | 545.0 | 1.39× faster |
| fromiter | 1,024 elements | 22,884.8 | 16,461.7 | 1.39× faster |
| Arguments: tobytes order | 512 × 3, float64 | 990.0 | 710.0 | 1.39× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,060.0 | 760.0 | 1.39× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 10,100.0 | 1.40× faster |
| vector norm: ord=3, axis=0 | 512 elements | 11,910.1 | 8,530.1 | 1.40× faster |
| sqrt | 1,024 elements | 1,085.8 | 777.0 | 1.40× faster |
| integer minimum | 1,024 elements, int64 | 769.0 | 545.5 | 1.41× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,060.2 | 8,530.1 | 1.41× faster |
| greater equal | 1,024 elements | 627.8 | 443.1 | 1.42× faster |
| Array method: reshape | 3 elements | 256.5 | 181.0 | 1.42× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,295.0 | 910.0 | 1.42× faster |
| concatenate | 1,024 elements | 1,076.0 | 756.0 | 1.42× faster |
| Output reuse: divide | 512 × 3, float64 | 1,470.1 | 1,030.0 | 1.43× faster |
| Arguments: astype dtype | 8 × 3, float64 | 400.0 | 280.0 | 1.43× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| flip | 3 elements | 534.0 | 368.5 | 1.45× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 14,500.5 | 10,000.0 | 1.45× faster |
| Arguments: fromiter count | 512 Python integers | 10,310.2 | 7,110.1 | 1.45× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,270.0 | 1,565.0 | 1.45× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 595.0 | 410.0 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,500.0 | 3,100.0 | 1.45× faster |
| Output reuse: logical not | 8 × 3, float64 | 450.1 | 310.0 | 1.45× faster |
| flip | 1,024 elements | 534.5 | 368.0 | 1.45× faster |
| floor divide | 3 elements | 442.6 | 304.4 | 1.45× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.5 | 1,100.0 | 1.46× faster |
| trunc | 3 elements | 483.0 | 331.5 | 1.46× faster |
| Arguments: asarray copy | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| float64 | scalar 1,024 | 196.0 | 133.0 | 1.47× faster |
| empty | 1,024 elements | 228.0 | 154.4 | 1.48× faster |
| float64 | scalar 3 | 196.5 | 133.0 | 1.48× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 18,801.0 | 12,700.0 | 1.48× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,250.0 | 11,600.0 | 1.49× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 4,300.0 | 1.49× faster |
| zeros | 3 elements | 214.5 | 143.6 | 1.49× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,580.0 | 2,390.0 | 1.50× faster |
| Arguments: array copy | 8 × 3, float64 | 255.0 | 170.0 | 1.50× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,620.0 | 1,080.0 | 1.50× faster |
| Output reuse: sqrt | 8 × 3, float64 | 435.0 | 290.0 | 1.50× faster |
| zeros | 1,024 elements | 345.0 | 229.7 | 1.50× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,501.0 | 11,600.0 | 1.51× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,500.5 | 8,900.0 | 1.52× faster |
| Output reuse: ceil | 8 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 2,500.0 | 1.52× faster |
| nvarray | 3 elements | 214.9 | 141.3 | 1.52× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,050.0 | 1.52× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 18,600.0 | 12,200.0 | 1.52× faster |
| iterable | 3 elements | 177.0 | 116.0 | 1.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,600.0 | 3,000.0 | 1.53× faster |
| concatenate | 3 elements | 655.5 | 427.5 | 1.53× faster |
| Array method: prod | 1,024 elements | 1,942.5 | 1,265.0 | 1.54× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,080.0 | 700.0 | 1.54× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,590.0 | 1,030.0 | 1.54× faster |
| Output reuse: floor | 8 × 3, float64 | 440.0 | 285.0 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| iterable | 1,024 elements | 179.5 | 115.5 | 1.55× faster |
| integer multiply | 1,024 elements, int64 | 793.3 | 510.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 2,700.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: hypot | 512 × 3, float64 | 11,720.2 | 7,520.1 | 1.56× faster |
| Output reuse: radians | 8 × 3, float64 | 460.0 | 295.0 | 1.56× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 13,900.0 | 8,900.0 | 1.56× faster |
| sqrt out | 512 elements | 940.0 | 600.0 | 1.57× faster |
| random.seed | seed value | 1,647.0 | 1,050.5 | 1.57× faster |
| arctan2 | 1,024 elements | 14,920.2 | 9,508.1 | 1.57× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,720.1 | 1,730.0 | 1.57× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 67,605.9 | 42,920.6 | 1.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 2,600.0 | 1.58× faster |
| atleast 1d | 1,024 elements | 345.5 | 219.0 | 1.58× faster |
| hypot | 1,024 elements | 9,287.1 | 5,851.0 | 1.59× faster |
| Arguments: astype copy | 8 × 3, float64 | 270.0 | 170.0 | 1.59× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,800.0 | 13,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,900.0 | 2,450.5 | 1.59× faster |
| Output reuse: isfinite | 512 × 3, float64 | 780.0 | 490.0 | 1.59× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,170.0 | 735.0 | 1.59× faster |
| atleast 1d | 3 elements | 347.5 | 218.0 | 1.59× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,070.0 | 670.0 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| maximum | 1,024 elements | 733.3 | 458.1 | 1.60× faster |
| empty | 3 elements | 215.9 | 134.5 | 1.61× faster |
| nvarray | 1,024 elements | 307.0 | 190.9 | 1.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,300.0 | 1.61× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,080.0 | 670.0 | 1.61× faster |
| Output reuse: negative | 512 × 3, float64 | 790.0 | 490.0 | 1.61× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,470.0 | 910.0 | 1.62× faster |
| Array method: astype | 1,024 elements | 887.4 | 548.5 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| minimum | 1,024 elements | 732.3 | 451.7 | 1.62× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,075.1 | 660.0 | 1.63× faster |
| signbit | 1,024 elements | 631.0 | 387.0 | 1.63× faster |
| Arguments: take clip | 512 × 3, float64 | 2,870.0 | 1,760.0 | 1.63× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 980.0 | 600.0 | 1.63× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,600.0 | 13,800.0 | 1.64× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,100.0 | 2,500.5 | 1.64× faster |
| fabs | 3 elements | 389.5 | 237.5 | 1.64× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 22,000.0 | 13,400.0 | 1.64× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,750.0 | 1,670.0 | 1.65× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 850.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,170.1 | 710.0 | 1.65× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,190.0 | 720.0 | 1.65× faster |
| where(condition): 1d | 8 elements | 430.0 | 260.0 | 1.65× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,501.0 | 13,600.0 | 1.65× faster |
| square | 1,024 elements | 764.5 | 461.5 | 1.66× faster |
| Output reuse: arccos | 8 × 3, float64 | 580.0 | 350.0 | 1.66× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,090.1 | 2,465.1 | 1.66× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 730.1 | 440.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,150.5 | 2,500.0 | 1.66× faster |
| copysign | 3 elements | 422.5 | 254.0 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Arguments: fromiter count | 8 Python integers | 870.1 | 520.0 | 1.67× faster |
| Output reuse: invert | 512 × 3, int64 | 820.0 | 490.0 | 1.67× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,290.1 | 770.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 2,500.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 2,500.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,900.0 | 1.68× faster |
| Arguments: bincount weights | 8 elements | 590.0 | 350.0 | 1.69× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 800.0 | 1.69× faster |
| take | 1,024 elements | 2,513.5 | 1,487.0 | 1.69× faster |
| Output reuse: rint | 8 × 3, float64 | 440.0 | 260.0 | 1.69× faster |
| Output reuse: add | 512 × 3, float64 | 1,135.0 | 670.0 | 1.69× faster |
| sign | 1,024 elements | 1,283.2 | 755.8 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.5 | 1,000.0 | 1.70× faster |
| Output reuse: abs | 512 × 3, float64 | 870.0 | 510.0 | 1.71× faster |
| log1p | 3 elements | 408.5 | 238.5 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,050.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,800.0 | 2,800.0 | 1.71× faster |
| integer subtract | 1,024 elements, int64 | 726.8 | 423.9 | 1.71× faster |
| frombuffer.writable | 3 elements | 297.5 | 173.5 | 1.71× faster |
| atleast 2d | 1,024 elements | 639.0 | 372.5 | 1.72× faster |
| Array method: max | 1,024 elements | 868.0 | 504.5 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,000.0 | 5,800.0 | 1.72× faster |
| Array method: flatten | 3 elements | 296.0 | 171.4 | 1.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,500.0 | 5,500.0 | 1.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 2,200.0 | 1.73× faster |
| subtract | 3 elements | 423.2 | 244.4 | 1.73× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 74,970.9 | 43,135.5 | 1.74× faster |
| Array method: copy | 3 elements | 291.7 | 167.7 | 1.74× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,385.1 | 6,540.1 | 1.74× faster |
| var | 3 elements | 10,836.6 | 6,218.6 | 1.74× faster |
| array | 3 elements | 380.8 | 218.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,300.0 | 3,600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,200.5 | 2,400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.5 | 800.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,900.0 | 5,650.0 | 1.75× faster |
| var | 1,024 elements | 13,229.7 | 7,510.1 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 850.5 | 1.76× faster |
| integer add | 1,024 elements, int64 | 723.4 | 410.0 | 1.76× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 850.0 | 1.76× faster |
| frombuffer.writable | 1,024 elements | 298.5 | 169.0 | 1.77× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 78,021.0 | 44,105.6 | 1.77× faster |
| bincount | 3 elements | 401.0 | 226.5 | 1.77× faster |
| Output reuse: cos | 8 × 3, float64 | 550.0 | 310.0 | 1.77× faster |
| integer absolute | 1,024 elements, int64 | 664.0 | 374.0 | 1.78× faster |
| log2 | 3 elements | 406.0 | 228.0 | 1.78× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 2,300.5 | 1.78× faster |
| Output reuse: divide | 8 × 3, float64 | 660.0 | 370.0 | 1.78× faster |
| diagonal | 1 × 3 | 847.5 | 475.0 | 1.78× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 386.3 | 216.4 | 1.79× faster |
| where(condition): 1d | 512 elements | 1,430.0 | 800.1 | 1.79× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,933.1 | 3,306.2 | 1.79× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,400.0 | 2,450.5 | 1.80× faster |
| Array method: min | 1,024 elements | 901.0 | 501.1 | 1.80× faster |
| integer abs | 1,024 elements, int64 | 670.2 | 372.6 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 20,901.0 | 11,600.0 | 1.80× faster |
| sinh | 3 elements | 403.5 | 223.5 | 1.81× faster |
| log | 3 elements | 435.0 | 240.5 | 1.81× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 800.0 | 1.81× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,450.0 | 800.0 | 1.81× faster |
| log10 | 3 elements | 406.5 | 224.0 | 1.81× faster |
| degrees | 3 elements | 381.5 | 210.1 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,000.0 | 5,500.0 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 3,300.0 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.5 | 3,300.0 | 1.82× faster |
| fmin | 3 elements | 469.5 | 258.0 | 1.82× faster |
| expm1 | 3 elements | 410.5 | 225.5 | 1.82× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 2,250.5 | 1.82× faster |
| empty like | 3 elements | 333.5 | 183.0 | 1.82× faster |
| bitwise and | 1,024 elements | 725.2 | 397.8 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,700.0 | 12,450.5 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,200.0 | 2,300.0 | 1.83× faster |
| radians | 3 elements | 390.7 | 213.4 | 1.83× faster |
| integer operator.multiply | 1,024 elements, int64 | 936.5 | 511.3 | 1.83× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,720.0 | 1,485.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,800.0 | 1.83× faster |
| Output reuse: subtract | 8 × 3, float64 | 660.0 | 360.0 | 1.83× faster |
| Output reuse: multiply | 8 × 3, float64 | 660.0 | 360.0 | 1.83× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 735.0 | 400.0 | 1.84× faster |
| Output reuse: sign | 8 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 65,660.8 | 35,670.4 | 1.84× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,050.5 | 2,200.0 | 1.84× faster |
| deg2rad | 3 elements | 380.0 | 206.2 | 1.84× faster |
| arcsin | 3 elements | 412.0 | 223.5 | 1.84× faster |
| rad2deg | 3 elements | 395.9 | 214.6 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,700.5 | 12,300.5 | 1.85× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,200.0 | 650.1 | 1.85× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 850.0 | 460.1 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,000.5 | 11,900.0 | 1.85× faster |
| linalg.norm | 1,024 elements | 1,623.8 | 877.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 2,700.0 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,000.5 | 12,400.0 | 1.85× faster |
| 3D vector addition | pre-existing rows | 438.3 | 236.2 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: empty like shape | 512 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,250.5 | 1,750.0 | 1.86× faster |
| rint | 3 elements | 408.0 | 219.5 | 1.86× faster |
| Arguments: transpose axes | 8 × 3, float64 | 670.0 | 360.0 | 1.86× faster |
| Arguments: transpose axes | 512 × 3, float64 | 690.0 | 370.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 560.0 | 300.0 | 1.87× faster |
| 2D vector addition | pre-existing rows | 433.9 | 232.1 | 1.87× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 32,230.5 | 17,215.2 | 1.87× faster |
| isscalar | 1,024 elements | 810.5 | 432.5 | 1.87× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 2,400.0 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 750.1 | 400.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,100.0 | 12,300.0 | 1.88× faster |
| bitwise or | 1,024 elements | 755.3 | 401.6 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,201.0 | 11,800.0 | 1.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,800.0 | 2,550.0 | 1.88× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,200.0 | 1,700.0 | 1.88× faster |
| multiply | 3 elements | 427.2 | 226.6 | 1.89× faster |
| fromiter | 3 elements | 827.0 | 438.5 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: add | 8 × 3, float64 | 680.0 | 360.0 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,300.5 | 11,800.0 | 1.89× faster |
| normalize | 1,024 elements | 3,117.1 | 1,647.3 | 1.89× faster |
| integer negative | 1,024 elements, int64 | 608.5 | 321.4 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,550.5 | 11,900.0 | 1.90× faster |
| integer operator.absolute | 1,024 elements, int64 | 719.8 | 379.7 | 1.90× faster |
| where(condition): 2d | 8 × 2 | 740.0 | 390.0 | 1.90× faster |
| repeat | 1,024 elements | 2,851.5 | 1,500.5 | 1.90× faster |
| add | 3 elements | 431.3 | 226.7 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 20,650.0 | 10,800.0 | 1.91× faster |
| bitwise xor | 1,024 elements | 725.1 | 379.1 | 1.91× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 13,200.0 | 6,900.0 | 1.91× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,560.1 | 2,380.1 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,600.0 | 5,000.0 | 1.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 2,600.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 2,600.0 | 1.92× faster |
| frombuffer | 3 elements | 329.0 | 171.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 2,700.0 | 1.93× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,350.0 | 700.0 | 1.93× faster |
| Arguments: argsort descending | 512 × 3, float64 | 11,840.1 | 6,130.1 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,700.0 | 1.94× faster |
| isnan | 3 elements | 385.5 | 198.5 | 1.94× faster |
| integer operator.negative | 1,024 elements, int64 | 684.3 | 352.0 | 1.94× faster |
| integer operator.subtract | 1,024 elements, int64 | 757.5 | 388.6 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,300.0 | 2,200.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,300.0 | 2,200.0 | 1.95× faster |
| fmax | 3 elements | 511.0 | 261.0 | 1.96× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 793.6 | 405.1 | 1.96× faster |
| frombuffer | 1,024 elements | 335.0 | 171.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 2,500.0 | 1.96× faster |
| arctan | 3 elements | 420.5 | 214.0 | 1.96× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 796.6 | 404.9 | 1.97× faster |
| arcsinh | 3 elements | 412.5 | 209.5 | 1.97× faster |
| Array protocol: unpickle | 3 int64 elements | 5,468.8 | 2,775.5 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,500.5 | 10,401.0 | 1.97× faster |
| fmin.different | 3 elements | 390.5 | 198.0 | 1.97× faster |
| ndim | 1,024 elements | 284.0 | 143.5 | 1.98× faster |
| matmul | 1,024 elements | 902.9 | 455.8 | 1.98× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,500.0 | 5,800.0 | 1.98× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,390.0 | 700.0 | 1.99× faster |
| atleast 2d | 3 elements | 631.5 | 318.0 | 1.99× faster |
| ndim | 3 elements | 278.5 | 140.0 | 1.99× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,600.0 | 10,350.5 | 1.99× faster |
| arccos | 3 elements | 379.0 | 190.1 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 850.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 450.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,701.0 | 9,850.5 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 2,150.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 650.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 650.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 560.0 | 280.0 | 2.00× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,460.1 | 730.0 | 2.00× faster |
| diagonal | 32 × 32 | 893.5 | 445.5 | 2.01× faster |
| operator.xor | 1,024 elements | 751.8 | 373.9 | 2.01× faster |
| squeeze | 1 × 16 × 64 | 356.0 | 177.0 | 2.01× faster |
| operator.divmod | 3 elements | 980.5 | 487.4 | 2.01× faster |
| exp | 3 elements | 433.0 | 215.0 | 2.01× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,600.5 | 11,700.0 | 2.02× faster |
| true divide | 3 elements | 415.0 | 205.4 | 2.02× faster |
| divide | 3 elements | 418.0 | 206.8 | 2.02× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 13,750.5 | 6,800.5 | 2.02× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 31,155.4 | 15,370.2 | 2.03× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,440.0 | 710.0 | 2.03× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,500.0 | 9,601.0 | 2.03× faster |
| isfinite | 3 elements | 418.5 | 206.0 | 2.03× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,801.0 | 11,701.0 | 2.03× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 31,235.4 | 15,350.2 | 2.03× faster |
| sin out | 8 elements | 550.0 | 270.0 | 2.04× faster |
| sinh | 1,024 elements | 11,555.7 | 5,667.1 | 2.04× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,100.0 | 2,500.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,000.0 | 9,800.0 | 2.04× faster |
| sqrt out | 8 elements | 490.0 | 240.0 | 2.04× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,711.7 | 3,777.1 | 2.04× faster |
| integer remainder | 1,024 elements, int64 | 7,725.7 | 3,783.2 | 2.04× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,450.0 | 710.0 | 2.04× faster |
| Output reuse: abs | 8 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| 3D vector subtraction | pre-existing rows | 434.7 | 212.7 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,200.0 | 2.05× faster |
| Output reuse: signbit | 8 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,250.5 | 9,900.0 | 2.05× faster |
| logical or | 1,024 elements | 1,717.6 | 839.0 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,100.0 | 2,000.0 | 2.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 1,950.0 | 2.05× faster |
| in-place mod | 1,024 elements | 8,000.0 | 3,900.0 | 2.05× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,770.1 | 1,350.0 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,200.0 | 9,350.0 | 2.05× faster |
| logical or | 3 elements | 468.6 | 228.0 | 2.06× faster |
| size | 3 elements | 325.0 | 158.0 | 2.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 14,400.0 | 7,000.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,750.5 | 9,100.0 | 2.06× faster |
| integer operator.add | 1,024 elements, int64 | 818.8 | 396.5 | 2.07× faster |
| logical xor | 3 elements | 436.9 | 211.5 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,500.5 | 2.07× faster |
| Output reuse: tan | 8 × 3, float64 | 620.0 | 300.0 | 2.07× faster |
| Array method: flatten | 1,024 elements | 502.3 | 242.7 | 2.07× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 700.0 | 2.07× faster |
| Output reuse: sin | 8 × 3, float64 | 570.0 | 275.0 | 2.07× faster |
| 2D vector component-wise multiplication | pre-existing rows | 443.9 | 214.0 | 2.07× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 32,080.4 | 15,465.2 | 2.07× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,350.0 | 650.0 | 2.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 14,550.5 | 7,001.0 | 2.08× faster |
| signbit | 3 elements | 408.5 | 196.5 | 2.08× faster |
| negative | 1,024 elements | 602.7 | 289.9 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 2,400.0 | 2.08× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,250.0 | 600.0 | 2.08× faster |
| Output reuse: left shift | 8 × 3, int64 | 730.0 | 350.0 | 2.09× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,600.5 | 11,300.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| Output reuse: isinf | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| 2D vector subtraction | pre-existing rows | 437.6 | 209.0 | 2.09× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,450.0 | 1,170.0 | 2.09× faster |
| isscalar | 3 elements | 843.0 | 402.5 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,100.0 | 2.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,100.0 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,300.0 | 4,900.0 | 2.10× faster |
| Arguments: take clip | 8 × 3, float64 | 1,370.0 | 650.0 | 2.11× faster |
| integer pow | 3 elements, int64 | 423.8 | 200.9 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| Output reuse: vecdot | 8 × 3, float64 | 930.0 | 440.0 | 2.11× faster |
| bitwise not | 1,024 elements | 574.5 | 271.7 | 2.11× faster |
| Output reuse: invert | 8 × 3, int64 | 445.0 | 210.0 | 2.12× faster |
| size | 1,024 elements | 327.5 | 154.5 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.5 | 2,500.0 | 2.12× faster |
| column stack | 1,024 elements | 3,013.5 | 1,420.5 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| Output reuse: right shift | 8 × 3, int64 | 765.0 | 360.0 | 2.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 16,600.0 | 7,800.0 | 2.13× faster |
| squared distance | 1,024 elements | 1,619.2 | 760.8 | 2.13× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,050.0 | 11,300.0 | 2.13× faster |
| empty like | 1,024 elements | 366.5 | 172.0 | 2.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,900.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,150.5 | 5,700.0 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,500.0 | 2.13× faster |
| integer power | 3 elements, int64 | 455.8 | 213.6 | 2.13× faster |
| Output reuse: stack | 512 × 3, float64 | 7,725.1 | 3,620.1 | 2.13× faster |
| bitwise invert | 1,024 elements | 576.3 | 269.9 | 2.14× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,735.6 | 3,621.7 | 2.14× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,200.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,200.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 2,200.0 | 2.14× faster |
| Output reuse: fabs | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| isinf | 3 elements | 419.0 | 196.0 | 2.14× faster |
| where(condition): 2d | 512 × 2 | 5,060.0 | 2,365.0 | 2.14× faster |
| dot | 1,024 elements | 737.3 | 344.5 | 2.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,850.5 | 4,600.0 | 2.14× faster |
| integer mod | 1,024 elements, int64 | 7,729.4 | 3,607.6 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| Output reuse: positive | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| Output reuse: isnan | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| invert | 1,024 elements | 581.1 | 270.8 | 2.15× faster |
| Array method: astype | 3 elements | 402.3 | 187.3 | 2.15× faster |
| arange | 3 elements | 458.0 | 213.2 | 2.15× faster |
| Array method: copy | 1,024 elements | 493.3 | 229.6 | 2.15× faster |
| arctan2 | 3 elements | 455.6 | 212.0 | 2.15× faster |
| integer divmod | 3 elements, int64 | 954.9 | 444.2 | 2.15× faster |
| 3D vector component-wise multiplication | pre-existing rows | 449.7 | 208.9 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 650.0 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,100.0 | 1,900.5 | 2.16× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,900.0 | 2.16× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,180.1 | 2,400.0 | 2.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,750.0 | 2,200.0 | 2.16× faster |
| Output reuse: concatenate | 8 × 3, float64 | 950.0 | 440.0 | 2.16× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,850.0 | 2.16× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| nonzero | 1,024 elements | 3,129.0 | 1,440.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,000.5 | 9,200.0 | 2.17× faster |
| abs | 1,024 elements | 628.3 | 288.5 | 2.18× faster |
| Output reuse: take | 8 × 3, float64 | 1,920.0 | 880.1 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 2,200.0 | 2.18× faster |
| copy | 3 elements | 536.0 | 245.5 | 2.18× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,060.0 | 1,400.0 | 2.19× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 17,050.5 | 7,800.0 | 2.19× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,336.6 | 610.7 | 2.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,600.0 | 5,300.0 | 2.19× faster |
| arange | 1,024 elements | 735.3 | 334.4 | 2.20× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,500.0 | 2.20× faster |
| Arguments: tobytes order | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| random.randint | 1,024 elements | 13,525.2 | 6,136.6 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,850.0 | 2,200.0 | 2.20× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 617.5 | 280.0 | 2.21× faster |
| Output reuse: sinh | 512 × 3, float64 | 16,980.2 | 7,695.1 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,300.0 | 2,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 2,400.0 | 2.21× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,190.1 | 2,350.0 | 2.21× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,665.1 | 2,100.0 | 2.22× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 2,250.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,700.0 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| integer divide | 1,024 elements, int64 | 2,449.8 | 1,101.0 | 2.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,900.0 | 2,200.0 | 2.23× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 2,200.0 | 2.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,400.0 | 2.23× faster |
| Output reuse: negative | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| Output reuse: clip | 512 × 3, float64 | 3,230.0 | 1,450.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,350.0 | 2,400.0 | 2.23× faster |
| integer subtract | 3 elements, int64 | 424.1 | 190.2 | 2.23× faster |
| integer pow | 1,024 elements, int64 | 2,002.5 | 897.9 | 2.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 5,200.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| ceil | 3 elements | 385.9 | 172.4 | 2.24× faster |
| tan | 3 elements | 402.6 | 179.4 | 2.24× faster |
| integer true divide | 1,024 elements, int64 | 2,471.8 | 1,099.7 | 2.25× faster |
| sin | 3 elements | 397.3 | 176.7 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,901.0 | 8,850.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,350.0 | 600.0 | 2.25× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.5 | 600.0 | 2.25× faster |
| cos | 3 elements | 388.4 | 172.4 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,201.0 | 8,500.0 | 2.26× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| 3D vector component-wise division | pre-existing rows | 424.4 | 186.6 | 2.27× faster |
| squared length | 1,024 elements | 774.6 | 340.3 | 2.28× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,300.0 | 8,450.5 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,600.0 | 11,200.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,100.0 | 10,100.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,000.5 | 11,800.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,550.5 | 11,600.5 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 2,400.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.5 | 2,400.0 | 2.29× faster |
| integer remainder | 3 elements, int64 | 430.6 | 187.8 | 2.29× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,050.5 | 7,000.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 7,000.0 | 2.30× faster |
| integer operator.power | 1,024 elements, int64 | 2,063.3 | 895.6 | 2.30× faster |
| floor | 3 elements | 433.0 | 187.9 | 2.30× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,550.0 | 670.0 | 2.31× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,140.1 | 925.0 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,150.0 | 11,300.0 | 2.31× faster |
| Array protocol: pickle | 3 int64 elements | 7,217.2 | 3,118.0 | 2.31× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,250.0 | 970.0 | 2.32× faster |
| Array method: all | 1,024 elements | 1,584.3 | 682.7 | 2.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,250.0 | 1,400.0 | 2.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,450.5 | 10,100.0 | 2.32× faster |
| right shift | 3 elements | 421.5 | 181.4 | 2.32× faster |
| integer greater | 3 elements, int64 | 432.4 | 185.9 | 2.33× faster |
| integer operator.power | 3 elements, int64 | 458.5 | 197.0 | 2.33× faster |
| 3D vector absolute value | pre-existing rows | 377.2 | 162.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| hypot | 3 elements | 440.8 | 188.8 | 2.33× faster |
| integer operator.invert | 1,024 elements, int64 | 665.0 | 284.8 | 2.33× faster |
| 2D vector component-wise division | pre-existing rows | 423.5 | 181.2 | 2.34× faster |
| integer equal | 3 elements, int64 | 426.9 | 182.2 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,200.0 | 9,900.0 | 2.34× faster |
| integer mod | 3 elements, int64 | 442.5 | 188.8 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,501.0 | 9,600.0 | 2.34× faster |
| 2D vector absolute value | pre-existing rows | 374.6 | 159.7 | 2.35× faster |
| array split | 1,024 elements | 9,268.6 | 3,947.0 | 2.35× faster |
| inner | 1,024 elements | 964.0 | 410.0 | 2.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 850.0 | 2.35× faster |
| integer floor divide | 3 elements, int64 | 449.9 | 191.1 | 2.35× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,561.8 | 1,088.1 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| maximum | 3 elements | 439.4 | 186.4 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,600.0 | 1,950.0 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 16,300.0 | 6,900.0 | 2.36× faster |
| integer add | 3 elements, int64 | 417.7 | 176.8 | 2.36× faster |
| integer less | 3 elements, int64 | 435.2 | 184.2 | 2.36× faster |
| less | 3 elements | 434.5 | 183.9 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,200.0 | 2,200.0 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 2,200.0 | 2.36× faster |
| Output reuse: cos | 512 × 3, float64 | 8,490.1 | 3,590.1 | 2.36× faster |
| left shift | 3 elements | 422.4 | 178.5 | 2.37× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,100.0 | 3,000.0 | 2.37× faster |
| equal | 3 elements | 436.7 | 184.5 | 2.37× faster |
| integer greater equal | 3 elements, int64 | 433.3 | 183.0 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 950.0 | 400.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| integer not equal | 3 elements, int64 | 434.2 | 182.8 | 2.38× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 905.1 | 380.9 | 2.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,400.5 | 9,400.0 | 2.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,400.5 | 5,200.0 | 2.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,500.5 | 9,850.5 | 2.39× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,625.0 | 1,100.1 | 2.39× faster |
| integer less equal | 3 elements, int64 | 434.4 | 181.6 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,100.0 | 2,550.0 | 2.39× faster |
| greater | 3 elements | 446.3 | 186.2 | 2.40× faster |
| absolute | 1,024 elements | 646.6 | 269.7 | 2.40× faster |
| integer multiply | 3 elements, int64 | 422.8 | 176.2 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.5 | 2,500.0 | 2.40× faster |
| bitwise or | 3 elements | 428.8 | 178.5 | 2.40× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 16,600.0 | 6,900.0 | 2.41× faster |
| logical and | 3 elements | 446.5 | 185.5 | 2.41× faster |
| integer power | 1,024 elements, int64 | 2,119.9 | 880.4 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 2,200.0 | 2.41× faster |
| bitwise and | 3 elements | 428.3 | 177.7 | 2.41× faster |
| Output reuse: hypot | 8 × 3, float64 | 820.0 | 340.0 | 2.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,900.5 | 1,200.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,500.0 | 3,100.0 | 2.42× faster |
| not equal | 3 elements | 439.8 | 181.7 | 2.42× faster |
| divmod | 3 elements | 958.0 | 395.5 | 2.42× faster |
| less equal | 3 elements | 439.4 | 181.4 | 2.42× faster |
| bitwise invert | 3 elements | 373.3 | 154.0 | 2.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,800.0 | 9,400.5 | 2.43× faster |
| greater equal | 3 elements | 439.4 | 181.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,700.0 | 700.0 | 2.43× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,400.0 | 2.43× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 680.0 | 280.0 | 2.43× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,300.0 | 3,000.0 | 2.43× faster |
| sin out | 512 elements | 3,870.0 | 1,590.0 | 2.43× faster |
| bitwise xor | 3 elements | 433.8 | 178.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,800.0 | 3,200.0 | 2.44× faster |
| invert | 3 elements | 375.3 | 153.8 | 2.44× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,735.0 | 1,530.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,250.5 | 2,150.5 | 2.44× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 16,850.0 | 6,900.0 | 2.44× faster |
| Output reuse: minimum | 8 × 3, float64 | 660.0 | 270.0 | 2.44× faster |
| minimum | 3 elements | 457.2 | 186.7 | 2.45× faster |
| integer positive | 3 elements, int64 | 392.7 | 160.3 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,200.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.5 | 2,200.0 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,950.0 | 1,200.0 | 2.46× faster |
| interp.periodic | 1,024 elements | 40,859.5 | 16,582.7 | 2.46× faster |
| integer absolute | 3 elements, int64 | 395.2 | 160.3 | 2.47× faster |
| integer abs | 3 elements, int64 | 392.5 | 159.2 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,850.0 | 750.0 | 2.47× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 3,000.0 | 2.47× faster |
| sign | 3 elements | 433.1 | 175.4 | 2.47× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,700.0 | 2.47× faster |
| cumprod | 1,024 elements | 5,452.7 | 2,205.4 | 2.47× faster |
| copy | 1,024 elements | 836.0 | 337.5 | 2.48× faster |
| result type | 3 elements | 262.9 | 106.1 | 2.48× faster |
| Output reuse: fmin | 8 × 3, float64 | 695.0 | 280.0 | 2.48× faster |
| result type | 1,024 elements | 262.9 | 105.9 | 2.48× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 720.0 | 290.0 | 2.48× faster |
| copysign | 1,024 elements | 1,303.5 | 523.0 | 2.49× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 17,200.0 | 6,900.0 | 2.49× faster |
| Output reuse: tan | 512 × 3, float64 | 11,500.2 | 4,600.1 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| in-place right shift | 1,024 elements | 1,500.0 | 600.0 | 2.50× faster |
| Output reuse: sin | 512 × 3, float64 | 9,000.1 | 3,600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.5 | 600.0 | 2.50× faster |
| positive | 3 elements | 394.1 | 157.5 | 2.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,050.5 | 9,600.0 | 2.51× faster |
| bitwise not | 3 elements | 385.9 | 153.6 | 2.51× faster |
| integer minimum | 3 elements, int64 | 428.9 | 170.7 | 2.51× faster |
| Output reuse: fmax | 8 × 3, float64 | 680.0 | 270.0 | 2.52× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| shape | 1,024 elements | 293.5 | 116.0 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,050.0 | 1,600.0 | 2.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| shape | 3 elements | 294.0 | 116.0 | 2.53× faster |
| where | 1,024 elements | 1,746.4 | 688.4 | 2.54× faster |
| Output reuse: maximum | 8 × 3, float64 | 660.0 | 260.0 | 2.54× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,640.1 | 1,040.0 | 2.54× faster |
| operator.right shift | 3 elements | 456.2 | 179.6 | 2.54× faster |
| operator.floordiv | 3 elements | 474.2 | 186.6 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 2,400.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,100.0 | 2,400.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.5 | 2,400.0 | 2.54× faster |
| bool | scalar 1,024 | 306.5 | 120.5 | 2.54× faster |
| integer operator.remainder | 3 elements, int64 | 478.9 | 188.2 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,200.0 | 2.55× faster |
| split | 1,024 elements | 10,048.6 | 3,944.6 | 2.55× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,700.0 | 3,800.0 | 2.55× faster |
| logical not | 3 elements | 386.5 | 151.4 | 2.55× faster |
| bool | scalar 3 | 294.0 | 115.0 | 2.56× faster |
| integer operator.greater | 3 elements, int64 | 462.4 | 180.5 | 2.56× faster |
| integer operator.less equal | 3 elements, int64 | 463.2 | 180.5 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,100.0 | 2.57× faster |
| random.rand | 3 elements | 771.5 | 300.0 | 2.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,150.5 | 2,000.0 | 2.58× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,100.5 | 4,300.0 | 2.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,650.0 | 1,800.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,301.0 | 9,400.0 | 2.59× faster |
| operator.matmul | 1,024 elements | 959.5 | 371.0 | 2.59× faster |
| integer operator.negative | 3 elements, int64 | 437.8 | 169.1 | 2.59× faster |
| integer operator.less | 3 elements, int64 | 462.9 | 178.7 | 2.59× faster |
| sqrt | 3 elements | 389.6 | 150.0 | 2.60× faster |
| integer negative | 3 elements, int64 | 418.8 | 161.2 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| integer operator.equal | 3 elements, int64 | 465.4 | 179.0 | 2.60× faster |
| Output reuse: not equal | 8 × 3, float64 | 650.0 | 250.0 | 2.60× faster |
| Output reuse: greater equal | 8 × 3, float64 | 650.0 | 250.0 | 2.60× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 650.0 | 250.0 | 2.60× faster |
| integer operator.absolute | 3 elements, int64 | 431.9 | 165.7 | 2.61× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,320.0 | 890.0 | 2.61× faster |
| integer divmod | 1,024 elements, int64 | 9,188.1 | 3,524.1 | 2.61× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 3,105.0 | 1,190.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,100.0 | 2.62× faster |
| integer operator.greater equal | 3 elements, int64 | 468.0 | 178.5 | 2.62× faster |
| operator.divmod | 1,024 elements | 9,342.3 | 3,562.1 | 2.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,600.0 | 2.62× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 800.0 | 2.62× faster |
| operator.left shift | 3 elements | 464.5 | 176.7 | 2.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,900.0 | 2.63× faster |
| flatnonzero | 1,024 elements | 3,928.0 | 1,492.5 | 2.63× faster |
| integer operator.not equal | 3 elements, int64 | 472.0 | 179.1 | 2.64× faster |
| nanmax | 1,024 elements, finite/NaN | 3,644.6 | 1,382.5 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,800.0 | 2,200.0 | 2.64× faster |
| integer operator.bitwise or | 3 elements, int64 | 470.7 | 178.4 | 2.64× faster |
| Output reuse: copysign | 8 × 3, float64 | 660.0 | 250.0 | 2.64× faster |
| integer maximum | 3 elements, int64 | 455.1 | 171.9 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,700.0 | 2,900.0 | 2.66× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 300.5 | 2.66× faster |
| integer operator.subtract | 3 elements, int64 | 459.0 | 172.4 | 2.66× faster |
| Output reuse: take | 512 × 3, float64 | 4,040.1 | 1,515.1 | 2.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| Output reuse: less equal | 8 × 3, float64 | 640.0 | 240.0 | 2.67× faster |
| nonzero | 3 elements | 701.5 | 262.5 | 2.67× faster |
| unravel index | 3 elements | 885.5 | 330.5 | 2.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| operator.xor | 3 elements | 475.1 | 176.9 | 2.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: greater | 8 × 3, float64 | 645.1 | 240.0 | 2.69× faster |
| integer operator.add | 3 elements, int64 | 464.0 | 172.5 | 2.69× faster |
| absolute | 3 elements | 395.0 | 146.7 | 2.69× faster |
| degrees | 1,024 elements | 1,680.7 | 623.9 | 2.69× faster |
| integer operator.bitwise and | 3 elements, int64 | 482.7 | 178.7 | 2.70× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,300.0 | 850.5 | 2.70× faster |
| array split | 3 elements | 8,101.6 | 2,994.5 | 2.71× faster |
| Output reuse: less | 8 × 3, float64 | 650.0 | 240.0 | 2.71× faster |
| column stack | 3 elements | 1,974.5 | 729.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,200.0 | 9,300.5 | 2.71× faster |
| prod | 1,024 elements | 2,925.0 | 1,079.5 | 2.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,150.5 | 1,900.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: round | 8 × 3, float64 | 1,330.0 | 490.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,600.0 | 3,900.0 | 2.72× faster |
| argmax | 1,024 elements | 1,602.5 | 589.5 | 2.72× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,250.5 | 4,500.0 | 2.72× faster |
| negative | 3 elements | 407.0 | 149.5 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,900.5 | 1,800.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 550.0 | 2.73× faster |
| Array method: sum | 1,024 elements | 908.5 | 332.6 | 2.73× faster |
| 2D vector unary plus | pre-existing rows | 406.0 | 148.4 | 2.74× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,450.0 | 530.0 | 2.74× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,101.0 | 8,800.0 | 2.74× faster |
| 3D vector unary plus | pre-existing rows | 405.1 | 147.9 | 2.74× faster |
| vstack | 1,024 elements | 2,920.0 | 1,066.0 | 2.74× faster |
| reshape | 1,024 elements | 864.0 | 315.0 | 2.74× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,800.0 | 3,200.0 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,650.0 | 600.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.5 | 2,000.0 | 2.75× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,100.5 | 7,300.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,550.5 | 3,100.0 | 2.76× faster |
| Arguments: interp period | 512 elements | 17,980.2 | 6,505.1 | 2.76× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,110.0 | 400.0 | 2.77× faster |
| operator.floordiv | 1,024 elements | 7,775.7 | 2,801.9 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,450.0 | 8,800.0 | 2.78× faster |
| Array method: prod | 3 elements | 733.0 | 263.5 | 2.78× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| transpose | 16 × 64 | 511.5 | 183.5 | 2.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,200.0 | 3,300.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| integer floor divide | 1,024 elements, int64 | 7,767.9 | 2,779.1 | 2.80× faster |
| integer operator.invert | 3 elements, int64 | 436.8 | 156.1 | 2.80× faster |
| transpose | 1 × 3 | 513.5 | 183.5 | 2.80× faster |
| sin | 1,024 elements | 6,343.3 | 2,266.5 | 2.80× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| integer operator.multiply | 3 elements, int64 | 483.4 | 172.5 | 2.80× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,245.0 | 800.1 | 2.81× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,250.5 | 7,200.0 | 2.81× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,150.0 | 6,800.5 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,350.5 | 1,900.0 | 2.82× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,760.1 | 980.0 | 2.82× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,815.1 | 1,350.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| Output reuse: equal | 8 × 3, float64 | 650.0 | 230.0 | 2.83× faster |
| integer operator.positive | 3 elements, int64 | 463.1 | 163.5 | 2.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,550.5 | 6,900.0 | 2.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,250.5 | 1,500.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,400.5 | 1,900.0 | 2.84× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| tan | 1,024 elements | 8,180.3 | 2,861.6 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,500.0 | 8,900.0 | 2.87× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,650.0 | 9,300.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.5 | 1,500.0 | 2.87× faster |
| cos | 1,024 elements | 6,321.8 | 2,203.3 | 2.87× faster |
| nanmin | 1,024 elements, finite/NaN | 3,704.0 | 1,289.5 | 2.87× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,100.0 | 9,400.0 | 2.88× faster |
| split | 3 elements | 9,166.6 | 3,173.5 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,320.0 | 800.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,800.5 | 2,000.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,950.0 | 1,700.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.5 | 1,400.0 | 2.93× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| array equiv | 1,024 elements | 2,613.5 | 890.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| isneginf | 1,024 elements | 1,976.0 | 672.5 | 2.94× faster |
| integer divide | 3 elements, int64 | 897.8 | 305.4 | 2.94× faster |
| diag | 3 elements | 1,260.0 | 427.0 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,301.0 | 8,900.0 | 2.96× faster |
| integer true divide | 3 elements, int64 | 903.8 | 305.7 | 2.96× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,450.0 | 2.97× faster |
| Array method: max | 3 elements | 652.6 | 219.7 | 2.97× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,500.0 | 1,850.0 | 2.97× faster |
| count nonzero | 3 elements | 412.5 | 138.5 | 2.98× faster |
| vstack | 3 elements | 2,270.0 | 762.0 | 2.98× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 816.8 | 274.1 | 2.98× faster |
| array equiv | 3 elements | 1,850.0 | 620.0 | 2.98× faster |
| intp | scalar 1,024 | 334.5 | 112.0 | 2.99× faster |
| abs | 3 elements | 417.8 | 139.7 | 2.99× faster |
| Array method: min | 3 elements | 651.5 | 217.5 | 3.00× faster |
| arcsinh | 1,024 elements | 18,005.7 | 6,005.1 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,550.5 | 1,850.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,201.0 | 1,400.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,500.5 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.5 | 500.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.5 | 500.0 | 3.00× faster |
| 2D vector negation | pre-existing rows | 419.1 | 139.4 | 3.01× faster |
| integer positive | 1,024 elements, int64 | 661.9 | 219.1 | 3.02× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 2,250.5 | 3.02× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,350.0 | 3.04× faster |
| Output reuse: positive | 512 × 3, float64 | 1,050.0 | 345.0 | 3.04× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| arccos | 1,024 elements | 6,245.9 | 2,050.5 | 3.05× faster |
| 3D vector negation | pre-existing rows | 428.5 | 140.6 | 3.05× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,530.0 | 830.0 | 3.05× faster |
| array equal | 1,024 elements | 2,131.5 | 698.5 | 3.05× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 473.0 | 155.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,600.0 | 3.06× faster |
| interp | 3 elements | 971.0 | 317.0 | 3.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| int64 | scalar 1,024 | 343.5 | 112.0 | 3.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| Array protocol: iter | 3 int64 elements | 719.9 | 233.2 | 3.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,550.0 | 500.0 | 3.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,550.5 | 500.0 | 3.10× faster |
| integer operator.true divide | 3 elements, int64 | 922.3 | 296.6 | 3.11× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,600.0 | 1,800.0 | 3.11× faster |
| sort | 3 elements, non-monotonic | 1,019.0 | 327.5 | 3.11× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,300.0 | 3.12× faster |
| rad2deg | 1,024 elements | 1,737.5 | 557.3 | 3.12× faster |
| fliplr | 3 elements | 444.5 | 142.5 | 3.12× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 16,645.2 | 5,315.0 | 3.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| fliplr | 1,024 elements | 445.0 | 142.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,800.0 | 1,850.0 | 3.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,200.0 | 700.0 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| diag | 32 elements | 1,684.5 | 533.5 | 3.16× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| interp.unordered | 3 elements | 1,027.0 | 325.0 | 3.16× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 904.5 | 285.8 | 3.16× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D vector addition | indexed row, tuple as right operand | 896.8 | 282.7 | 3.17× faster |
| round.decimals | 3 elements | 3,246.0 | 1,022.0 | 3.18× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,700.0 | 3.18× faster |
| eye | 32 × 32 | 1,639.0 | 515.0 | 3.18× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 901.9 | 283.3 | 3.18× faster |
| Arguments: index range | 512 × 3, float64 | 27,210.4 | 8,540.1 | 3.19× faster |
| reshape | 3 elements | 884.5 | 277.5 | 3.19× faster |
| int64 | scalar 3 | 365.5 | 114.5 | 3.19× faster |
| Array method: any | 3 elements | 1,347.5 | 422.0 | 3.19× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,790.0 | 870.0 | 3.21× faster |
| eye | 2 × 2 | 1,262.0 | 393.5 | 3.21× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,320.0 | 720.0 | 3.22× faster |
| around.decimals | 3 elements | 3,191.0 | 989.5 | 3.22× faster |
| ptp | 1,024 elements | 2,972.5 | 921.5 | 3.23× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,150.0 | 1,900.0 | 3.24× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,270.1 | 1,010.0 | 3.24× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| intp | scalar 3 | 365.0 | 112.0 | 3.26× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,765.1 | 1,460.0 | 3.26× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 22,200.0 | 6,800.0 | 3.26× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,250.5 | 1,300.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,800.0 | 3.28× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 700.0 | 3.29× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 934.6 | 283.9 | 3.29× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,953.4 | 10,291.1 | 3.30× faster |
| distance | 1,024 elements | 2,721.5 | 824.7 | 3.30× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,650.5 | 500.0 | 3.30× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,350.5 | 1,300.0 | 3.35× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,600.0 | 3.38× faster |
| 3D vector addition | indexed row, tuple as right operand | 962.7 | 284.2 | 3.39× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 22,700.0 | 6,700.5 | 3.39× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,650.5 | 8,400.0 | 3.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,800.0 | 1,700.0 | 3.41× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,815.0 | 530.0 | 3.42× faster |
| Output reuse: stack | 8 × 3, float64 | 2,915.0 | 850.0 | 3.43× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,225.4 | 8,210.1 | 3.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| integer operator.positive | 1,024 elements, int64 | 744.3 | 214.8 | 3.47× faster |
| Array protocol: iter | 1,024 int64 elements | 34,808.5 | 10,017.1 | 3.47× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,745.1 | 500.0 | 3.49× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 600.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.5 | 400.0 | 3.50× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,210.1 | 2,910.0 | 3.51× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,400.5 | 4,100.0 | 3.51× faster |
| Output reuse: clip | 8 × 3, float64 | 2,460.0 | 700.0 | 3.51× faster |
| isposinf | 1,024 elements | 2,543.0 | 721.0 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,700.0 | 3,600.0 | 3.53× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 30,701.0 | 8,700.0 | 3.53× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,700.0 | 3.53× faster |
| count nonzero | 1,024 elements | 911.0 | 257.5 | 3.54× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 887.6 | 250.7 | 3.54× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,050.0 | 575.0 | 3.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.5 | 1,400.0 | 3.57× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,300.5 | 4,000.5 | 3.57× faster |
| trace | 32 × 32 | 1,453.5 | 406.5 | 3.58× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 31,200.5 | 8,700.0 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,000.0 | 3,900.0 | 3.59× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,295.1 | 2,030.0 | 3.59× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 916.7 | 254.0 | 3.61× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,300.0 | 3.62× faster |
| frombuffer.offset | 1,024 elements | 684.5 | 189.0 | 3.62× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,040.0 | 286.9 | 3.62× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,800.5 | 3,800.0 | 3.63× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,900.0 | 4,100.0 | 3.63× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,650.5 | 4,300.0 | 3.64× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.5 | 1,400.0 | 3.64× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 29,150.5 | 8,001.0 | 3.64× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,160.0 | 1,140.0 | 3.65× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,650.0 | 1,000.0 | 3.65× faster |
| searchsorted | 1,024 elements | 13,884.7 | 3,788.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| frombuffer.offset | 3 elements | 681.0 | 185.5 | 3.67× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,460.0 | 670.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,900.0 | 3,500.0 | 3.69× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,300.0 | 3.69× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,300.0 | 3.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,300.0 | 3.69× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,455.0 | 1,205.0 | 3.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,480.0 | 940.0 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,700.0 | 3,700.0 | 3.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,100.0 | 3,800.0 | 3.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,100.0 | 3,800.0 | 3.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,050.0 | 3.71× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,820.1 | 490.0 | 3.71× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,570.1 | 960.0 | 3.72× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,610.1 | 970.0 | 3.72× faster |
| array equal | 3 elements | 1,595.5 | 427.0 | 3.74× faster |
| argmin | 1,024 elements | 1,671.5 | 446.0 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: radians | 512 × 3, float64 | 2,290.0 | 610.0 | 3.75× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,076.8 | 285.6 | 3.77× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,480.0 | 920.1 | 3.78× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,820.0 | 480.0 | 3.79× faster |
| positive | 1,024 elements | 840.7 | 221.4 | 3.80× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,300.0 | 3,500.0 | 3.80× faster |
| full | 1,024 elements | 1,078.0 | 283.0 | 3.81× faster |
| matmul | 3 elements | 803.8 | 210.7 | 3.81× faster |
| outer | 1,024 elements | 11,898.7 | 3,112.0 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,400.0 | 3,500.0 | 3.83× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,150.0 | 300.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.5 | 1,200.0 | 3.83× faster |
| stack | 1,024 elements | 3,534.6 | 921.2 | 3.84× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,250.5 | 3,450.5 | 3.84× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,035.1 | 1,050.0 | 3.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,700.0 | 2,000.0 | 3.85× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,901.0 | 2,300.0 | 3.87× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| broadcast arrays | 1,024 elements | 1,541.0 | 397.5 | 3.88× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,010.0 | 260.0 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 3,500.0 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,450.0 | 3,200.0 | 3.89× faster |
| broadcast arrays | 3 elements | 1,549.5 | 398.0 | 3.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,250.0 | 3,400.0 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| ravel multi index | 3 elements | 1,052.5 | 269.5 | 3.91× faster |
| diff | 1,024 elements | 3,438.0 | 879.0 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,300.0 | 3,900.0 | 3.92× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,950.0 | 3,300.0 | 3.92× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,350.5 | 3,400.0 | 3.93× faster |
| Arguments: stack dtype | 8 × 3, float64 | 3,760.0 | 950.0 | 3.96× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,750.0 | 1,200.0 | 3.96× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,575.1 | 2,165.0 | 3.96× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,100.0 | 3,800.0 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,750.0 | 3,200.0 | 3.98× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,750.5 | 3,200.0 | 3.98× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,750.5 | 3,200.0 | 3.98× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,315.1 | 330.0 | 3.99× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 1,400.5 | 4.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,400.0 | 3,850.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| broadcast shapes | 1,024 elements | 1,422.0 | 354.5 | 4.01× faster |
| broadcast shapes | 3 elements | 1,390.0 | 346.5 | 4.01× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,120.1 | 2,270.1 | 4.02× faster |
| trace | 1 × 3 | 1,524.0 | 379.0 | 4.02× faster |
| linalg.det | 32 × 32 | 10,298.6 | 2,559.6 | 4.02× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,700.0 | 3,400.0 | 4.03× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,290.0 | 320.0 | 4.03× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,280.0 | 1,060.0 | 4.04× faster |
| rollaxis | 1 × 3 | 818.0 | 201.5 | 4.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,250.0 | 3,750.5 | 4.07× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,730.1 | 425.0 | 4.07× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,400.0 | 4.07× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,026.0 | 251.8 | 4.07× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,100.0 | 4.09× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,051.1 | 256.8 | 4.09× faster |
| vecdot | 3 elements | 714.5 | 174.5 | 4.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| Array method: sum | 3 elements | 640.4 | 155.9 | 4.11× faster |
| determinant | 32 × 32 | 11,190.6 | 2,719.1 | 4.12× faster |
| cumsum | 1,024 elements | 4,386.1 | 1,065.5 | 4.12× faster |
| Arguments: searchsorted right | 512 elements | 1,280.1 | 310.0 | 4.13× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,250.0 | 3,200.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,350.1 | 1,050.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,700.0 | 650.0 | 4.15× faster |
| flatnonzero | 3 elements | 1,458.0 | 351.0 | 4.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,550.5 | 3,500.0 | 4.16× faster |
| where | 3 elements | 847.3 | 203.5 | 4.16× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,380.0 | 330.0 | 4.18× faster |
| ix  | 1,024 elements | 2,943.6 | 703.0 | 4.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,700.0 | 3,500.0 | 4.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,600.0 | 3,000.0 | 4.20× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,390.0 | 330.0 | 4.21× faster |
| integer operator.matmul | 3 elements, int64 | 798.1 | 188.5 | 4.23× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 734.0 | 173.3 | 4.24× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 740.3 | 174.5 | 4.24× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,850.0 | 3,500.0 | 4.24× faster |
| ix  | 3 elements | 2,948.5 | 694.6 | 4.24× faster |
| Array method: any | 1,024 elements | 1,745.0 | 411.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,350.5 | 2,900.0 | 4.26× faster |
| linspace: dtype=int64 | 512 samples | 8,050.1 | 1,890.0 | 4.26× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,500.0 | 3,400.0 | 4.26× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,410.0 | 330.0 | 4.27× faster |
| rollaxis | 16 × 64 | 895.5 | 209.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,000.0 | 700.0 | 4.29× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,965.4 | 6,990.1 | 4.29× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,695.0 | 860.0 | 4.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,880.0 | 900.0 | 4.31× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,290.0 | 1,690.0 | 4.31× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,350.0 | 1,700.0 | 4.32× faster |
| full | 3 elements | 748.0 | 173.0 | 4.32× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 766.0 | 176.8 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| amax | 1,024 elements | 1,887.9 | 435.5 | 4.34× faster |
| stack | 3 elements | 2,588.8 | 597.0 | 4.34× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,023.7 | 236.0 | 4.34× faster |
| all | 1,024 elements | 2,690.7 | 620.1 | 4.34× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 758.2 | 174.4 | 4.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,400.0 | 1,700.0 | 4.35× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,050.5 | 700.0 | 4.36× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D vector addition | existing row, tuple as right operand | 739.2 | 168.8 | 4.38× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,375.1 | 2,140.0 | 4.38× faster |
| 2D vector subtraction | existing row, tuple as right operand | 745.2 | 170.0 | 4.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,700.0 | 1,300.0 | 4.38× faster |
| identity | 32 × 32 | 2,346.0 | 533.5 | 4.40× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 738.6 | 167.9 | 4.40× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,069.0 | 243.0 | 4.40× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,255.2 | 2,330.0 | 4.40× faster |
| Output reuse: sum | 512 × 3, float64 | 8,720.1 | 1,980.1 | 4.40× faster |
| diff | 3 elements | 2,634.5 | 598.0 | 4.41× faster |
| interp.unordered | 1,024 elements | 61,331.3 | 13,904.7 | 4.41× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,051.1 | 238.2 | 4.41× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 758.6 | 171.8 | 4.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,045.7 | 236.4 | 4.42× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.5 | 700.0 | 4.43× faster |
| 3D vector addition | existing row, tuple as right operand | 760.3 | 171.5 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,965.0 | 440.0 | 4.47× faster |
| 3D vector subtraction | existing row, tuple as right operand | 769.6 | 172.3 | 4.47× faster |
| amin | 1,024 elements | 1,933.6 | 432.7 | 4.47× faster |
| moveaxis | 16 × 64 | 3,395.5 | 759.0 | 4.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| Arguments: searchsorted right | 8 elements | 1,260.1 | 280.0 | 4.50× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 762.4 | 169.1 | 4.51× faster |
| fabs | 1,024 elements | 1,797.0 | 398.5 | 4.51× faster |
| Arguments: index range | 8 × 3, float64 | 2,900.1 | 640.0 | 4.53× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 784.4 | 172.1 | 4.56× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,055.0 | 450.0 | 4.57× faster |
| full like | 1,024 elements | 1,421.0 | 311.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| unique: return counts | 512 elements | 14,650.2 | 3,180.1 | 4.61× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,350.2 | 2,240.0 | 4.62× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,550.5 | 1,200.0 | 4.63× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,215.0 | 690.0 | 4.66× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 750.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| in-place bitwise and | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.5 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.5 | 600.0 | 4.67× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,570.0 | 550.1 | 4.67× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,290.0 | 490.0 | 4.67× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,090.1 | 870.0 | 4.70× faster |
| hstack | 1,024 elements | 2,510.5 | 533.6 | 4.70× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,200.5 | 1,100.0 | 4.73× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,750.0 | 1,000.0 | 4.75× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,750.0 | 1,000.0 | 4.75× faster |
| indices | 32 × 32 | 3,903.1 | 821.0 | 4.75× faster |
| 2D vector subtraction | existing row, tuple as left operand | 828.8 | 173.3 | 4.78× faster |
| 2D vector cross product | pre-existing rows | 491.3 | 102.7 | 4.78× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,350.0 | 700.0 | 4.79× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,350.5 | 700.0 | 4.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,595.0 | 750.0 | 4.79× faster |
| radians | 1,024 elements | 1,739.5 | 362.6 | 4.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| identity | 2 × 2 | 2,021.5 | 419.5 | 4.82× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,010.1 | 830.1 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| zeros like: dtype=bool | 8 elements | 1,210.0 | 250.0 | 4.84× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| Arguments: unique equal nan | 512 elements | 13,390.2 | 2,750.0 | 4.87× faster |
| deg2rad | 1,024 elements | 1,681.4 | 345.3 | 4.87× faster |
| 2D vector addition | existing row, tuple as left operand | 835.9 | 171.3 | 4.88× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,900.0 | 5,100.0 | 4.88× faster |
| 3D vector addition | existing row, tuple as left operand | 863.9 | 176.7 | 4.89× faster |
| take | 3 elements | 1,313.5 | 268.5 | 4.89× faster |
| Output reuse: std | 512 × 3, float64 | 30,535.4 | 6,225.0 | 4.91× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,730.1 | 760.0 | 4.91× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,400.0 | 1,100.0 | 4.91× faster |
| ones | 1,024 elements | 1,323.5 | 268.9 | 4.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,450.0 | 700.0 | 4.93× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,450.5 | 700.0 | 4.93× faster |
| Output reuse: var | 512 × 3, float64 | 28,760.4 | 5,830.1 | 4.93× faster |
| 3D vector subtraction | existing row, tuple as left operand | 863.4 | 175.0 | 4.93× faster |
| full like | 3 elements | 1,006.0 | 203.0 | 4.96× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,490.1 | 700.0 | 4.99× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,575.4 | 6,130.1 | 4.99× faster |
| broadcast to | 1,024 elements | 3,041.0 | 608.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,500.0 | 900.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 900.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,500.0 | 700.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,500.0 | 700.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,250.5 | 650.0 | 5.00× faster |
| cross | 1,024 × 3 | 28,741.4 | 5,743.0 | 5.00× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,995.0 | 595.0 | 5.03× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,050.5 | 1,400.0 | 5.04× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,420.2 | 2,840.0 | 5.08× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,540.0 | 500.0 | 5.08× faster |
| Arguments: std correction | 512 × 3, float64 | 30,240.4 | 5,950.0 | 5.08× faster |
| ones like | 1,024 elements | 1,612.5 | 316.5 | 5.09× faster |
| unique: return index | 512 elements | 14,115.2 | 2,770.0 | 5.10× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,560.1 | 690.0 | 5.16× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,480.1 | 480.0 | 5.17× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,470.0 | 670.0 | 5.18× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,350.1 | 1,610.0 | 5.19× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| expand dims | 1,024 elements | 2,088.5 | 401.5 | 5.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 900.0 | 5.22× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,050.0 | 200.0 | 5.25× faster |
| inner | 3 elements | 827.5 | 157.5 | 5.25× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,840.2 | 1,680.0 | 5.26× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,105.1 | 780.0 | 5.26× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,710.4 | 5,830.1 | 5.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,800.0 | 1,100.0 | 5.27× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,270.0 | 430.0 | 5.28× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,950.5 | 1,500.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,435.4 | 5,540.1 | 5.31× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 8,000.0 | 1,500.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 900.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| zeros like: dtype=float | 8 elements | 1,200.0 | 225.0 | 5.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.5 | 600.0 | 5.33× faster |
| outer | 3 elements | 1,955.0 | 366.0 | 5.34× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,070.3 | 3,570.0 | 5.34× faster |
| zeros like: dtype=bool | 512 elements | 1,340.0 | 250.0 | 5.36× faster |
| Arguments: var correction | 512 × 3, float64 | 29,535.4 | 5,510.1 | 5.36× faster |
| repeat | 3 elements | 1,219.5 | 227.5 | 5.36× faster |
| zeros like: dtype=int | 8 elements | 1,210.1 | 225.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.5 | 1,300.0 | 5.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.5 | 1,300.0 | 5.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| Arguments: array split axis | 512 × 3, float64 | 7,950.1 | 1,470.0 | 5.41× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,901.0 | 4,600.0 | 5.41× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,250.5 | 600.0 | 5.42× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 22,100.0 | 4,050.0 | 5.46× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,420.4 | 5,380.0 | 5.47× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,075.1 | 1,470.0 | 5.49× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 1,200.5 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,600.0 | 650.0 | 5.54× faster |
| array | 1,024 elements | 27,839.4 | 5,021.9 | 5.54× faster |
| expand dims | 3 elements | 2,200.5 | 393.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 8,400.0 | 1,500.0 | 5.60× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,200.0 | 750.0 | 5.60× faster |
| Array method: all | 3 elements | 1,252.3 | 223.4 | 5.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,850.5 | 1,400.0 | 5.61× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 2,750.0 | 490.0 | 5.61× faster |
| operator.matmul | 3 elements | 825.5 | 146.5 | 5.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 1,100.0 | 5.64× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,410.0 | 250.0 | 5.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,900.0 | 1,400.5 | 5.64× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,870.1 | 860.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| meshgrid | two 32-element vectors | 18,071.7 | 3,188.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,250.0 | 1,100.0 | 5.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,000.0 | 5.70× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,720.0 | 300.0 | 5.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,200.0 | 5.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,200.0 | 5.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,750.0 | 1,000.0 | 5.75× faster |
| ravel multi index | 1,024 elements | 4,816.6 | 837.0 | 5.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,100.5 | 1,400.0 | 5.79× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,585.3 | 3,370.0 | 5.81× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 1,200.0 | 5.83× faster |
| zeros like: dtype=float | 512 elements | 1,460.1 | 250.0 | 5.84× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,220.0 | 550.0 | 5.85× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,835.9 | 12,775.2 | 5.86× faster |
| dot | 3 elements | 632.3 | 106.7 | 5.93× faster |
| 3D vector dot product | pre-existing rows | 602.0 | 101.5 | 5.93× faster |
| broadcast to | 3 elements | 3,053.5 | 514.5 | 5.93× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 45,700.5 | 7,700.0 | 5.94× faster |
| Output reuse: prod | 512 × 3, float64 | 8,490.1 | 1,430.0 | 5.94× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 63,745.8 | 10,715.1 | 5.95× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,340.0 | 560.1 | 5.96× faster |
| moveaxis | 1 × 3 | 4,864.1 | 815.5 | 5.96× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,590.1 | 1,270.0 | 5.98× faster |
| 2D vector dot product | pre-existing rows | 595.4 | 99.6 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 1,200.0 | 6.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 900.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 200.0 | 6.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,740.0 | 290.0 | 6.00× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,740.1 | 790.0 | 6.00× faster |
| zeros like: dtype=int | 512 elements | 1,500.1 | 250.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,200.5 | 1,200.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.5 | 1,000.0 | 6.00× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,380.0 | 560.0 | 6.04× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.5 | 1,000.0 | 6.10× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,445.1 | 1,220.0 | 6.10× faster |
| 3D vector squared length | pre-existing rows | 652.4 | 106.9 | 6.10× faster |
| Output reuse: ptp | 512 × 3, float64 | 35,220.5 | 5,770.1 | 6.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,500.5 | 900.0 | 6.11× faster |
| 2D vector squared length | pre-existing rows | 653.6 | 106.2 | 6.15× faster |
| sum | 1,024 elements | 2,063.4 | 333.0 | 6.20× faster |
| random.uniform | 3 elements | 1,876.5 | 302.0 | 6.21× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 80,171.0 | 12,845.2 | 6.24× faster |
| Output reuse: mean | 512 × 3, float64 | 12,235.2 | 1,960.0 | 6.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 47,901.0 | 7,600.0 | 6.30× faster |
| clip | 1,024 elements | 3,453.9 | 546.7 | 6.32× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 21,500.0 | 3,400.0 | 6.32× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| Array method: mean | 1,024 elements | 3,580.0 | 562.0 | 6.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 450.0 | 6.44× faster |
| Array protocol: contains | 1,024 int64 elements | 2,224.3 | 344.3 | 6.46× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,600.0 | 700.0 | 6.57× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,885.8 | 8,900.1 | 6.62× faster |
| ptp | 3 elements | 2,254.0 | 338.0 | 6.67× faster |
| ones like | 3 elements | 1,242.5 | 185.5 | 6.70× faster |
| around | 3 elements | 1,344.0 | 200.5 | 6.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,700.0 | 700.0 | 6.71× faster |
| meshgrid | two 3-element vectors | 15,743.7 | 2,341.0 | 6.73× faster |
| squared length | 3 elements | 690.8 | 102.6 | 6.73× faster |
| Arguments: interp period | 8 elements | 10,795.1 | 1,590.0 | 6.79× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,770.0 | 260.0 | 6.81× faster |
| ones | 3 elements | 966.2 | 140.6 | 6.87× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 400.0 | 6.88× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,980.1 | 720.0 | 6.92× faster |
| linspace: dtype=bool | 512 samples | 7,340.1 | 1,060.0 | 6.92× faster |
| linspace: dtype=float64 | 512 samples | 6,795.1 | 975.0 | 6.97× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 500.0 | 7.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,960.0 | 280.0 | 7.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,800.0 | 400.0 | 7.00× faster |
| Output reuse: prod | 8 × 3, float64 | 2,240.1 | 320.0 | 7.00× faster |
| Output reuse: sum | 8 × 3, float64 | 2,315.1 | 330.0 | 7.02× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 8,305.1 | 1,180.0 | 7.04× faster |
| argmax | 3 elements | 1,387.0 | 197.0 | 7.04× faster |
| Output reuse: amax | 512 × 3, float64 | 18,220.2 | 2,580.1 | 7.06× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,940.1 | 840.0 | 7.07× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 64,885.9 | 9,110.1 | 7.12× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,045.1 | 1,970.0 | 7.13× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,450.5 | 1,600.0 | 7.16× faster |
| hstack | 3 elements | 1,699.3 | 237.4 | 7.16× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,800.1 | 390.0 | 7.18× faster |
| argwhere | 1,024 elements | 6,191.1 | 860.2 | 7.20× faster |
| searchsorted | 3 elements | 1,210.0 | 168.0 | 7.20× faster |
| isneginf | 3 elements | 1,431.5 | 198.5 | 7.21× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,380.0 | 330.0 | 7.21× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,740.0 | 240.0 | 7.25× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,545.0 | 900.0 | 7.27× faster |
| Output reuse: amin | 512 × 3, float64 | 17,870.2 | 2,450.1 | 7.29× faster |
| Array method: mean | 3 elements | 2,810.5 | 384.5 | 7.31× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 450.0 | 7.33× faster |
| diagflat | 32 elements | 4,901.1 | 665.5 | 7.36× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,700.0 | 500.0 | 7.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,450.0 | 600.0 | 7.42× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,915.1 | 790.0 | 7.49× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,945.1 | 790.0 | 7.53× faster |
| argmin | 3 elements | 1,492.0 | 197.0 | 7.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,701.0 | 1,800.0 | 7.61× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,665.1 | 870.0 | 7.66× faster |
| Output reuse: amin | 8 × 3, float64 | 2,430.1 | 315.0 | 7.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| argsort | 3 elements, non-monotonic | 1,704.5 | 219.0 | 7.78× faster |
| interp.periodic | 3 elements | 12,835.2 | 1,648.5 | 7.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,400.0 | 1,700.0 | 7.88× faster |
| zeros like | 3 elements | 1,212.8 | 153.2 | 7.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| std | 1,024 elements | 14,042.2 | 1,737.0 | 8.08× faster |
| Output reuse: amax | 8 × 3, float64 | 2,530.0 | 310.0 | 8.16× faster |
| Array protocol: repr | 1,024 int64 elements | 44,094.6 | 5,401.3 | 8.16× faster |
| Output reuse: all | 8 × 3, float64 | 2,370.0 | 290.0 | 8.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 450.0 | 8.22× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,740.3 | 3,250.0 | 8.23× faster |
| linspace: dtype=int64 | 8 samples | 6,715.1 | 810.0 | 8.29× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,285.1 | 1,120.0 | 8.29× faster |
| linspace: endpoint=False | 512 samples | 5,570.1 | 670.0 | 8.31× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,400.0 | 1,600.0 | 8.38× faster |
| zeros like | 1,024 elements | 1,638.5 | 195.2 | 8.39× faster |
| Output reuse: any | 8 × 3, float64 | 2,365.1 | 280.0 | 8.45× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,865.0 | 220.0 | 8.48× faster |
| linspace | 1,024 elements | 6,576.9 | 773.9 | 8.50× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,910.1 | 810.0 | 8.53× faster |
| linspace: retstep=True | 512 samples | 6,170.1 | 720.0 | 8.57× faster |
| prod | 3 elements | 1,701.0 | 198.0 | 8.59× faster |
| round | 3 elements | 1,369.1 | 159.3 | 8.59× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,450.0 | 400.0 | 8.62× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,640.0 | 420.0 | 8.67× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,905.1 | 790.0 | 8.74× faster |
| diagflat | 3 elements | 4,407.6 | 502.0 | 8.78× faster |
| Arguments: unique options | 512 elements | 34,360.5 | 3,900.1 | 8.81× faster |
| cumsum | 3 elements | 1,953.0 | 220.0 | 8.88× faster |
| indices | 2 × 2 | 2,951.5 | 328.5 | 8.98× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,830.1 | 760.0 | 8.99× faster |
| isclose | 1,024 elements | 21,666.3 | 2,366.5 | 9.16× faster |
| isposinf | 3 elements | 1,827.0 | 198.0 | 9.23× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,565.5 | 3,625.1 | 9.26× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,050.5 | 2,900.0 | 9.33× faster |
| clip | 3 elements | 2,433.2 | 257.8 | 9.44× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,060.1 | 1,170.0 | 9.45× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,430.1 | 250.0 | 9.72× faster |
| 3D vector squared distance | pre-existing rows | 1,139.3 | 117.2 | 9.72× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 13,800.0 | 1,400.0 | 9.86× faster |
| tile | 1,024 elements | 4,496.1 | 455.0 | 9.88× faster |
| 2D vector squared distance | pre-existing rows | 1,139.9 | 115.3 | 9.89× faster |
| any | 3 elements | 2,334.5 | 234.5 | 9.96× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,540.0 | 255.0 | 9.96× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,901.0 | 2,900.0 | 9.97× faster |
| mean | 1,024 elements | 3,828.6 | 383.0 | 10.00× faster |
| amax | 3 elements | 1,616.2 | 160.3 | 10.08× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,550.1 | 350.0 | 10.14× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,350.1 | 230.0 | 10.22× faster |
| linalg.det | 3 × 3 | 3,114.3 | 304.5 | 10.23× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,465.1 | 240.0 | 10.27× faster |
| linspace: dtype=float64 | 8 samples | 5,970.1 | 580.0 | 10.29× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 13,400.0 | 1,300.0 | 10.31× faster |
| squared distance | 3 elements | 1,163.6 | 112.3 | 10.36× faster |
| amin | 3 elements | 1,643.7 | 157.3 | 10.45× faster |
| Output reuse: all | 512 × 3, float64 | 8,440.1 | 805.0 | 10.48× faster |
| determinant | 3 × 3 | 3,472.7 | 330.5 | 10.51× faster |
| cumprod | 3 elements | 1,860.1 | 177.0 | 10.51× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,580.1 | 340.0 | 10.53× faster |
| sum | 3 elements | 1,708.2 | 161.3 | 10.59× faster |
| linspace: retstep=True | 8 samples | 5,395.1 | 500.1 | 10.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 13,800.0 | 1,250.0 | 11.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,460.9 | 5,920.1 | 11.06× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 65,295.8 | 5,900.1 | 11.07× faster |
| linspace: dtype=bool | 8 samples | 6,425.1 | 575.0 | 11.17× faster |
| linspace: endpoint=False | 8 samples | 4,815.0 | 430.0 | 11.20× faster |
| allclose | 1,024 elements | 24,561.3 | 2,187.0 | 11.23× faster |
| nansum | 1,024 elements, finite/NaN | 8,532.6 | 756.5 | 11.28× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 57,880.8 | 4,980.1 | 11.62× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,055.1 | 260.1 | 11.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,100.0 | 1,200.0 | 11.75× faster |
| 3D vector distance | pre-existing rows | 1,978.9 | 165.4 | 11.96× faster |
| distance | 3 elements | 2,077.8 | 173.5 | 11.98× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 26,070.3 | 2,170.1 | 12.01× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,590.1 | 380.0 | 12.08× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 26,130.3 | 2,160.0 | 12.10× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 71,500.9 | 5,910.1 | 12.10× faster |
| any | 1,024 elements | 2,863.0 | 234.5 | 12.21× faster |
| Output reuse: any | 512 × 3, float64 | 7,845.1 | 640.0 | 12.26× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,610.1 | 375.0 | 12.29× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 27,685.3 | 2,250.0 | 12.30× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 70,315.9 | 5,600.1 | 12.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,900.0 | 1,100.0 | 12.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,950.5 | 1,100.0 | 12.68× faster |
| 3D vector length (norm) | pre-existing rows | 1,449.9 | 113.2 | 12.81× faster |
| 2D vector distance | pre-existing rows | 1,960.0 | 152.5 | 12.85× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 76,081.0 | 5,900.1 | 12.89× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,200.0 | 1,100.0 | 12.91× faster |
| 2D vector length (norm) | pre-existing rows | 1,455.9 | 112.0 | 13.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 3,785.0 | 290.0 | 13.05× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 75,361.0 | 5,720.1 | 13.17× faster |
| linalg.norm | 3 elements | 1,567.4 | 118.7 | 13.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,950.5 | 1,100.0 | 13.59× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,950.5 | 1,100.0 | 13.59× faster |
| all | 3 elements | 2,232.5 | 163.2 | 13.68× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,100.0 | 1,100.0 | 13.73× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,350.0 | 1,100.0 | 13.95× faster |
| unravel index | 1,024 elements | 14,722.2 | 1,054.5 | 13.96× faster |
| unique: return index | 8 elements | 9,650.1 | 690.0 | 13.99× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 20,670.3 | 1,475.0 | 14.01× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,950.1 | 280.0 | 14.11× faster |
| mean | 3 elements | 3,294.0 | 232.5 | 14.17× faster |
| Output reuse: mean | 8 × 3, float64 | 4,975.0 | 330.0 | 15.08× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,195.1 | 210.0 | 15.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| normalize | 3 elements | 2,289.1 | 146.6 | 15.61× faster |
| nansum | 3 elements, finite/NaN | 5,068.1 | 322.5 | 15.72× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,860.1 | 240.0 | 16.08× faster |
| 3D vector normalization | pre-existing rows | 2,320.7 | 143.6 | 16.16× faster |
| 2D vector normalization | pre-existing rows | 2,263.1 | 138.7 | 16.32× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,100.5 | 800.0 | 16.38× faster |
| argwhere | 3 elements | 2,974.7 | 180.6 | 16.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,300.5 | 800.0 | 16.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,400.5 | 800.0 | 16.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,500.0 | 800.0 | 16.88× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 339,019.6 | 19,575.2 | 17.32× faster |
| roll | 1,024 elements | 10,054.6 | 580.0 | 17.34× faster |
| Output reuse: var | 8 × 3, float64 | 11,120.1 | 640.0 | 17.38× faster |
| nanmax | 3 elements, finite/NaN | 3,231.5 | 183.0 | 17.66× faster |
| linspace | 3 elements | 5,278.9 | 298.7 | 17.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,250.5 | 800.0 | 17.81× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,300.0 | 800.0 | 17.88× faster |
| tile | 3 elements | 4,007.1 | 223.5 | 17.93× faster |
| Array protocol: contains | 3 int64 elements | 1,763.6 | 97.4 | 18.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,600.0 | 800.0 | 18.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,600.5 | 800.0 | 18.25× faster |
| Output reuse: std | 8 × 3, float64 | 11,840.1 | 645.1 | 18.35× faster |
| nanmin | 3 elements, finite/NaN | 3,217.5 | 173.5 | 18.54× faster |
| unique: axis=0, return counts | 512 × 2 | 250,553.3 | 13,190.2 | 19.00× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,235.2 | 560.0 | 20.06× faster |
| unique: axis=0, return index | 512 × 2 | 264,068.5 | 13,060.2 | 20.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,150.5 | 600.0 | 20.25× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,280.1 | 310.1 | 20.25× faster |
| roll | 3 elements | 9,167.6 | 447.5 | 20.49× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,300.0 | 600.0 | 20.50× faster |
| unique: return counts | 8 elements | 11,245.2 | 540.0 | 20.82× faster |
| Arguments: var correction | 8 × 3, float64 | 10,930.1 | 520.0 | 21.02× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,650.5 | 600.0 | 21.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,900.0 | 600.0 | 21.50× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 66,610.8 | 3,080.1 | 21.63× faster |
| random.randint | 3 elements | 6,776.1 | 312.5 | 21.68× faster |
| linspace: array endpoints, axis=1 | 8 samples | 19,180.2 | 875.0 | 21.92× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 263,573.5 | 11,940.2 | 22.07× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 71,145.9 | 2,920.0 | 24.37× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,210.2 | 500.0 | 24.42× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,700.0 | 600.0 | 24.50× faster |
| Arguments: std correction | 8 × 3, float64 | 11,610.2 | 470.0 | 24.70× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,540.8 | 2,530.1 | 24.72× faster |
| sum function: out | 512 × 4 × 3, float64 | 53,825.7 | 2,100.0 | 25.63× faster |
| unique: return index, return counts, return inverse | 8 elements | 21,575.3 | 815.0 | 26.47× faster |
| Arguments: var dtype | 8 × 3, float64 | 12,450.1 | 470.0 | 26.49× faster |
| mean function: out | 512 × 4 × 3, float64 | 78,541.0 | 2,960.0 | 26.53× faster |
| Arguments: unique options | 8 elements | 22,185.3 | 830.0 | 26.73× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,200.0 | 600.0 | 27.00× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,995.2 | 460.0 | 28.25× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 62,215.8 | 2,170.0 | 28.67× faster |
| unique | 3 elements | 9,600.0 | 328.7 | 29.21× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 54,445.7 | 1,830.0 | 29.75× faster |
| unique with inverse indices | 8 elements, int64, reversed | 15,050.5 | 500.0 | 30.10× faster |
| Arguments: index memoryview | 8 × 3, float64 | 6,725.1 | 220.0 | 30.57× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 19,100.0 | 600.0 | 31.83× faster |
| isclose | 3 elements | 17,261.2 | 526.5 | 32.78× faster |
| sum method: out | 512 × 4 × 3, float64 | 84,066.1 | 2,400.0 | 35.03× faster |
| std | 3 elements | 12,679.2 | 340.0 | 37.29× faster |
| Arguments: unique equal nan | 8 elements | 19,575.3 | 490.0 | 39.95× faster |
| allclose | 3 elements | 20,057.8 | 446.5 | 44.92× faster |
| unique: axis=0, return index | 8 × 2 | 46,165.6 | 790.0 | 58.44× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 55,575.7 | 910.0 | 61.07× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 71,900.9 | 1,000.0 | 71.90× faster |
| unique: axis=0, return counts | 8 × 2 | 59,040.8 | 805.0 | 73.34× faster |
| 3D vector cross product | pre-existing rows | 20,455.3 | 149.4 | 136.92× faster |
| cross | 3 elements | 23,582.3 | 161.4 | 146.11× faster |
| Array protocol: repr | 3 int64 elements | 31,004.4 | 163.2 | 189.98× faster |
| coplanar | 4 points | 29,075.4 | 73.5 | 395.58× faster |
| coplanar | 1,024 points | 1,309,847.6 | 1,528.0 | 857.23× faster |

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

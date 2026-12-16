# nvarray full benchmark (x86_64, linux)

**2026-12-15 18:19 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1951/1997**
Median nvarray vs NumPy: **2.62× faster** · Average nvarray vs NumPy: **4.90× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,800.2 | 20,420.3 | 1.38× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,000.0 | 2,700.0 | 1.35× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 14,530.2 | 19,310.3 | 1.33× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 747.8 | 953.0 | 1.27× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 703.2 | 889.4 | 1.26× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,050.5 | 21,550.5 | 1.26× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,001.0 | 21,401.0 | 1.26× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,830.2 | 15,985.2 | 1.25× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 715.7 | 888.7 | 1.24× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,100.0 | 18,701.0 | 1.24× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 718.1 | 883.4 | 1.23× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,400.0 | 18,800.0 | 1.22× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 858.1 | 1,036.7 | 1.21× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,500.0 | 18,600.0 | 1.20× slower |
| right shift **NumPy wins** | 1,024 elements | 837.1 | 1,003.4 | 1.20× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,113.1 | 7,305.1 | 1.19× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,000.0 | 21,200.0 | 1.18× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 752.4 | 882.9 | 1.17× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,000.0 | 20,950.5 | 1.16× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 761.7 | 883.4 | 1.16× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 22,900.0 | 26,500.0 | 1.16× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 763.8 | 878.5 | 1.15× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 775.1 | 884.0 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,400.0 | 18,700.0 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,700.0 | 18,800.0 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,700.0 | 18,700.0 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,701.0 | 18,700.0 | 1.12× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 23,501.0 | 26,300.0 | 1.12× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 23,100.0 | 25,850.5 | 1.12× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,400.0 | 18,300.5 | 1.12× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 2,000.0 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 23,800.0 | 26,100.0 | 1.10× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 16,780.2 | 18,295.2 | 1.09× slower |
| bincount **NumPy wins** | 1,024 elements | 1,314.5 | 1,391.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 120.0 | 124.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 120.5 | 124.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 120.5 | 124.0 | 1.03× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 666.2 | 684.6 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 121.0 | 124.0 | 1.02× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 719.1 | 726.6 | 1.01× slower |
| isfinite **NumPy wins** | 1,024 elements | 726.0 | 733.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 81.4 | 81.9 | 1.01× slower |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,600.0 | 15,600.0 | same speed |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 900.0 | 900.0 | same speed |
| Arguments: astype copy | 512 × 3, float64 | 210.0 | 210.0 | same speed |
| Output reuse: expm1 | 8 × 3, float64 | 620.0 | 620.0 | same speed |
| Array protocol: len | 3 int64 elements | 82.1 | 81.9 | 1.00× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 116,587.1 | 116,301.1 | 1.00× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 26,000.5 | 25,900.0 | 1.00× faster |
| Output reuse: log2 | 8 × 3, float64 | 640.0 | 630.0 | 1.02× faster |
| Array method: transpose | 3 elements | 310.5 | 304.0 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 273.9 | 266.0 | 1.03× faster |
| Array method: transpose | 1,024 elements | 310.5 | 301.0 | 1.03× faster |
| Output reuse: exp | 8 × 3, float64 | 650.0 | 630.0 | 1.03× faster |
| Array method: tolist | 1,024 elements | 25,122.3 | 24,165.3 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 138,825.4 | 133,186.8 | 1.04× faster |
| vecdot | 1,024 elements | 975.5 | 932.5 | 1.05× faster |
| Arguments: asarray copy | 512 × 3, float64 | 210.0 | 200.0 | 1.05× faster |
| Output reuse: log | 8 × 3, float64 | 650.0 | 615.0 | 1.06× faster |
| Array method: tolist | 3 elements | 213.0 | 201.3 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 180.0 | 170.0 | 1.06× faster |
| operator.left shift | 1,024 elements | 769.6 | 725.8 | 1.06× faster |
| left shift | 1,024 elements | 758.3 | 711.8 | 1.07× faster |
| power | 1,024 elements | 14,278.2 | 13,310.2 | 1.07× faster |
| pow | 1,024 elements | 14,273.2 | 13,267.7 | 1.08× faster |
| Output reuse: arctan | 8 × 3, float64 | 670.0 | 620.0 | 1.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 3,300.5 | 1.09× faster |
| Output reuse: log1p | 8 × 3, float64 | 690.0 | 630.0 | 1.10× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,760.0 | 1,600.0 | 1.10× faster |
| integer operator.equal | 1,024 elements, int64 | 715.2 | 649.6 | 1.10× faster |
| Arguments: bincount weights | 512 elements | 1,080.0 | 980.0 | 1.10× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,590.0 | 2,350.1 | 1.10× faster |
| integer operator.not equal | 1,024 elements, int64 | 722.4 | 653.3 | 1.11× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 450.8 | 405.7 | 1.11× faster |
| random.uniform | 1,024 elements | 8,219.6 | 7,389.6 | 1.11× faster |
| Output reuse: arcsin | 8 × 3, float64 | 690.0 | 620.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 111,319.0 | 99,844.4 | 1.11× faster |
| logical not | 1,024 elements | 1,115.7 | 999.1 | 1.12× faster |
| fmin.different | 1,024 elements | 777.0 | 695.5 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 317.5 | 283.5 | 1.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Output reuse: degrees | 8 × 3, float64 | 540.0 | 480.0 | 1.12× faster |
| fmin | 1,024 elements | 932.0 | 828.0 | 1.13× faster |
| nvarray | 3 elements | 204.3 | 180.6 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 205.0 | 180.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,511.8 | 2,191.6 | 1.15× faster |
| Output reuse: power | 512 × 3, float64 | 24,360.3 | 21,235.3 | 1.15× faster |
| pow | 3 elements | 434.5 | 376.9 | 1.15× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 23,580.3 | 20,445.3 | 1.15× faster |
| Output reuse: log10 | 8 × 3, float64 | 740.0 | 640.0 | 1.16× faster |
| divmod | 1,024 elements | 10,055.5 | 8,690.3 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 89,203.7 | 77,091.0 | 1.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 3,100.0 | 1.16× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,440.0 | 1,240.0 | 1.16× faster |
| power | 3 elements | 436.3 | 375.4 | 1.16× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 16,400.5 | 14,100.0 | 1.16× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 570.1 | 490.0 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 210.0 | 180.0 | 1.17× faster |
| integer maximum | 1,024 elements, int64 | 931.8 | 793.7 | 1.17× faster |
| floor divide | 3 elements | 456.4 | 386.3 | 1.18× faster |
| interp | 1,024 elements | 6,394.1 | 5,376.1 | 1.19× faster |
| remainder | 1,024 elements | 7,630.7 | 6,393.8 | 1.19× faster |
| mod | 3 elements | 416.5 | 348.5 | 1.20× faster |
| mod | 1,024 elements | 7,622.7 | 6,375.4 | 1.20× faster |
| remainder | 3 elements | 413.0 | 342.5 | 1.21× faster |
| Array method: tobytes | 3 elements | 169.4 | 139.7 | 1.21× faster |
| Output reuse: isinf | 512 × 3, float64 | 890.0 | 730.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| fmax | 1,024 elements | 974.5 | 792.5 | 1.23× faster |
| not equal | 1,024 elements | 591.7 | 480.8 | 1.23× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,760.1 | 4,680.1 | 1.23× faster |
| Array method: reshape | 1,024 elements | 264.1 | 214.4 | 1.23× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 238.0 | 192.5 | 1.24× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 2,800.0 | 1.25× faster |
| integer minimum | 1,024 elements, int64 | 871.8 | 696.6 | 1.25× faster |
| Output reuse: trunc | 8 × 3, float64 | 530.0 | 420.0 | 1.26× faster |
| Output reuse: square | 8 × 3, float64 | 530.0 | 420.0 | 1.26× faster |
| maximum | 1,024 elements | 742.1 | 583.5 | 1.27× faster |
| add | 1,024 elements | 797.6 | 625.8 | 1.27× faster |
| true divide | 1,024 elements | 944.7 | 738.9 | 1.28× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,720.0 | 3,660.0 | 1.29× faster |
| equal | 1,024 elements | 655.4 | 508.2 | 1.29× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,525.1 | 1,180.0 | 1.29× faster |
| Arguments: astype copy | 8 × 3, float64 | 220.0 | 170.0 | 1.29× faster |
| greater | 1,024 elements | 694.6 | 536.1 | 1.30× faster |
| Output reuse: cos | 8 × 3, float64 | 625.0 | 480.0 | 1.30× faster |
| isinf | 1,024 elements | 742.0 | 564.0 | 1.32× faster |
| Array method: ravel | 3 elements | 192.4 | 146.1 | 1.32× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 990.0 | 750.0 | 1.32× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,760.0 | 1,320.0 | 1.33× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 2,968.0 | 2,225.4 | 1.33× faster |
| divide | 1,024 elements | 950.7 | 712.1 | 1.34× faster |
| Output reuse: sinh | 8 × 3, float64 | 830.0 | 620.0 | 1.34× faster |
| less | 1,024 elements | 614.9 | 459.0 | 1.34× faster |
| square | 3 elements | 466.0 | 347.0 | 1.34× faster |
| floor divide | 1,024 elements | 10,456.4 | 7,785.0 | 1.34× faster |
| Array method: ravel | 1,024 elements | 192.1 | 142.8 | 1.35× faster |
| Output reuse: less | 512 × 3, float64 | 1,050.1 | 780.0 | 1.35× faster |
| Output reuse: greater | 512 × 3, float64 | 1,050.1 | 780.0 | 1.35× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,710.0 | 1,270.0 | 1.35× faster |
| greater equal | 1,024 elements | 682.2 | 502.6 | 1.36× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,060.0 | 780.0 | 1.36× faster |
| Arguments: tobytes order | 512 × 3, float64 | 980.0 | 720.0 | 1.36× faster |
| logical and | 1,024 elements | 1,637.8 | 1,202.5 | 1.36× faster |
| logical xor | 1,024 elements | 1,714.9 | 1,257.1 | 1.36× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,060.0 | 770.0 | 1.38× faster |
| less equal | 1,024 elements | 626.5 | 454.5 | 1.38× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,740.0 | 1,260.0 | 1.38× faster |
| Output reuse: equal | 512 × 3, float64 | 1,050.0 | 760.0 | 1.38× faster |
| zeros | 1,024 elements | 311.4 | 225.2 | 1.38× faster |
| Output reuse: sin | 8 × 3, float64 | 650.0 | 470.0 | 1.38× faster |
| Arguments: empty like shape | 512 × 3, float64 | 540.0 | 390.0 | 1.38× faster |
| flip | 1,024 elements | 568.0 | 409.5 | 1.39× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,055.0 | 760.0 | 1.39× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,000.0 | 720.0 | 1.39× faster |
| Output reuse: trunc | 512 × 3, float64 | 1,000.0 | 720.0 | 1.39× faster |
| squeeze | 1 × 3 | 367.5 | 263.5 | 1.39× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,780.2 | 9,880.1 | 1.39× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 600.0 | 430.0 | 1.40× faster |
| empty | 1,024 elements | 245.3 | 175.7 | 1.40× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,300.0 | 4,500.0 | 1.40× faster |
| Output reuse: isnan | 512 × 3, float64 | 840.0 | 600.0 | 1.40× faster |
| fromiter | 1,024 elements | 21,444.3 | 15,296.7 | 1.40× faster |
| Arguments: fromiter count | 512 Python integers | 11,030.1 | 7,865.1 | 1.40× faster |
| Array method: reshape | 3 elements | 268.2 | 191.2 | 1.40× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,875.2 | 9,860.2 | 1.41× faster |
| trunc | 3 elements | 528.5 | 375.0 | 1.41× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,320.0 | 1,645.0 | 1.41× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,880.1 | 3,445.1 | 1.42× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,200.0 | 1.42× faster |
| float64 | scalar 1,024 | 214.5 | 151.0 | 1.42× faster |
| zeros | 3 elements | 205.2 | 144.1 | 1.42× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| float64 | scalar 3 | 216.0 | 151.0 | 1.43× faster |
| Output reuse: arccos | 8 × 3, float64 | 690.0 | 480.0 | 1.44× faster |
| Output reuse: remainder | 8 × 3, float64 | 980.0 | 680.0 | 1.44× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,600.0 | 1,110.0 | 1.44× faster |
| integer operator.multiply | 1,024 elements, int64 | 759.4 | 525.9 | 1.44× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,070.1 | 740.1 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,100.0 | 1.45× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,440.0 | 990.0 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,100.0 | 3,500.0 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,100.0 | 2,800.0 | 1.46× faster |
| trunc | 1,024 elements | 867.0 | 591.0 | 1.47× faster |
| Output reuse: tan | 8 × 3, float64 | 690.0 | 470.0 | 1.47× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,310.0 | 890.1 | 1.47× faster |
| Array method: prod | 1,024 elements | 1,888.5 | 1,278.5 | 1.48× faster |
| nvarray | 1,024 elements | 313.2 | 211.6 | 1.48× faster |
| random.seed | seed value | 1,599.0 | 1,079.0 | 1.48× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,680.0 | 1,130.0 | 1.49× faster |
| isnan | 1,024 elements | 660.5 | 442.5 | 1.49× faster |
| Output reuse: power | 8 × 3, float64 | 1,150.0 | 770.0 | 1.49× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,080.0 | 720.1 | 1.50× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,740.1 | 3,160.1 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 1,100.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 480.0 | 320.0 | 1.50× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,640.0 | 1,760.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.5 | 2,600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,650.5 | 1,100.0 | 1.50× faster |
| Arguments: take clip | 512 × 3, float64 | 2,740.1 | 1,820.1 | 1.51× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,450.0 | 960.1 | 1.51× faster |
| Output reuse: square | 512 × 3, float64 | 1,000.0 | 660.0 | 1.52× faster |
| Output reuse: sign | 512 × 3, float64 | 1,910.0 | 1,260.0 | 1.52× faster |
| sqrt | 1,024 elements | 1,354.6 | 893.0 | 1.52× faster |
| where(condition): 1d | 8 elements | 410.0 | 270.0 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,950.0 | 2,600.0 | 1.52× faster |
| integer multiply | 1,024 elements, int64 | 815.7 | 536.8 | 1.52× faster |
| subtract | 3 elements | 396.2 | 260.4 | 1.52× faster |
| empty | 3 elements | 217.7 | 143.0 | 1.52× faster |
| divide | 3 elements | 385.5 | 252.8 | 1.52× faster |
| multiply | 1,024 elements | 798.6 | 523.3 | 1.53× faster |
| concatenate | 3 elements | 693.5 | 454.0 | 1.53× faster |
| ceil | 1,024 elements | 681.3 | 445.8 | 1.53× faster |
| sign | 1,024 elements | 1,248.2 | 813.7 | 1.53× faster |
| Arguments: astype dtype | 8 × 3, float64 | 430.0 | 280.1 | 1.54× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,000.0 | 1,300.0 | 1.54× faster |
| iterable | 1,024 elements | 167.0 | 108.5 | 1.54× faster |
| atleast 1d | 3 elements | 352.5 | 229.0 | 1.54× faster |
| add | 3 elements | 436.9 | 283.2 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| concatenate | 1,024 elements | 1,132.0 | 732.0 | 1.55× faster |
| subtract | 1,024 elements | 822.7 | 531.2 | 1.55× faster |
| unique | 1,024 elements | 13,927.2 | 8,990.7 | 1.55× faster |
| multiply | 3 elements | 404.6 | 260.3 | 1.55× faster |
| true divide | 3 elements | 394.2 | 253.6 | 1.55× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 3,600.0 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.5 | 900.0 | 1.56× faster |
| Array method: astype | 1,024 elements | 884.8 | 568.2 | 1.56× faster |
| iterable | 3 elements | 169.0 | 108.5 | 1.56× faster |
| Output reuse: signbit | 512 × 3, float64 | 810.0 | 520.0 | 1.56× faster |
| Arguments: transpose axes | 8 × 3, float64 | 670.0 | 430.0 | 1.56× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,580.1 | 2,920.0 | 1.57× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 910.0 | 580.0 | 1.57× faster |
| flip | 3 elements | 621.5 | 394.5 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,200.0 | 1.58× faster |
| Output reuse: radians | 8 × 3, float64 | 540.0 | 340.0 | 1.59× faster |
| Output reuse: logical not | 8 × 3, float64 | 540.0 | 340.0 | 1.59× faster |
| atleast 1d | 1,024 elements | 346.0 | 217.5 | 1.59× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 2,700.0 | 1.59× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 2,500.0 | 1.60× faster |
| array | 3 elements | 354.2 | 221.1 | 1.60× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,900.0 | 4,300.0 | 1.60× faster |
| Array method: copy | 3 elements | 284.5 | 177.1 | 1.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,800.0 | 1.61× faster |
| Array method: flatten | 3 elements | 285.2 | 177.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 2,600.0 | 1.62× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 3,400.0 | 1.62× faster |
| sqrt out | 512 elements | 890.1 | 550.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,050.0 | 1.62× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,317.9 | 3,283.5 | 1.62× faster |
| take | 1,024 elements | 2,384.5 | 1,470.0 | 1.62× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 64,525.9 | 39,710.6 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 2,700.0 | 1.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,900.0 | 1.63× faster |
| Arguments: fromiter count | 8 Python integers | 930.1 | 570.0 | 1.63× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,580.0 | 1,580.0 | 1.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,900.0 | 3,000.0 | 1.63× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 690.0 | 420.0 | 1.64× faster |
| Output reuse: divide | 512 × 3, float64 | 1,750.0 | 1,060.0 | 1.65× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,650.4 | 19,120.3 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,100.0 | 6,100.0 | 1.66× faster |
| minimum | 1,024 elements | 758.2 | 457.0 | 1.66× faster |
| hypot | 1,024 elements | 10,697.2 | 6,431.3 | 1.66× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.5 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.5 | 900.0 | 1.67× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,070.9 | 38,080.5 | 1.68× faster |
| Output reuse: invert | 512 × 3, int64 | 850.0 | 505.1 | 1.68× faster |
| Output reuse: floor | 512 × 3, float64 | 995.0 | 590.0 | 1.69× faster |
| signbit | 1,024 elements | 705.5 | 417.5 | 1.69× faster |
| square | 1,024 elements | 835.0 | 492.5 | 1.70× faster |
| frombuffer.writable | 1,024 elements | 297.0 | 175.0 | 1.70× faster |
| where(condition): 1d | 512 elements | 1,460.0 | 860.0 | 1.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| bitwise or | 1,024 elements | 729.0 | 428.6 | 1.70× faster |
| Output reuse: rint | 512 × 3, float64 | 980.0 | 575.0 | 1.70× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 7,500.0 | 4,400.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,200.0 | 3,050.5 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,900.0 | 5,800.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,900.0 | 5,800.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| floor | 1,024 elements | 699.8 | 407.3 | 1.72× faster |
| bitwise xor | 1,024 elements | 768.1 | 446.1 | 1.72× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,100.0 | 1,800.0 | 1.72× faster |
| atleast 2d | 1,024 elements | 596.5 | 346.0 | 1.72× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 5,000.0 | 2,900.0 | 1.72× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,500.0 | 2,600.0 | 1.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,500.0 | 2,600.0 | 1.73× faster |
| Array method: min | 1,024 elements | 909.7 | 525.1 | 1.73× faster |
| degrees | 3 elements | 396.4 | 228.5 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,900.0 | 1.74× faster |
| atleast 2d | 3 elements | 633.0 | 364.0 | 1.74× faster |
| Output reuse: ceil | 512 × 3, float64 | 1,020.0 | 585.0 | 1.74× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,320.0 | 755.1 | 1.75× faster |
| Output reuse: argmax | 512 × 3, float64 | 5,265.1 | 3,010.0 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,550.5 | 2,600.5 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: rint | 8 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,300.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,201.0 | 5,800.0 | 1.76× faster |
| sin out | 8 elements | 475.0 | 270.0 | 1.76× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,320.0 | 750.0 | 1.76× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,270.0 | 720.0 | 1.76× faster |
| Arguments: bincount weights | 8 elements | 600.0 | 340.0 | 1.76× faster |
| Array method: max | 1,024 elements | 898.4 | 509.0 | 1.77× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,450.0 | 1,940.0 | 1.78× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 37,915.5 | 21,300.2 | 1.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,450.5 | 2,500.0 | 1.78× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 15,850.5 | 8,900.0 | 1.78× faster |
| rad2deg | 3 elements | 431.7 | 242.3 | 1.78× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,260.1 | 2,385.0 | 1.79× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,340.0 | 750.1 | 1.79× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 7,150.5 | 4,000.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,900.0 | 3,300.0 | 1.79× faster |
| round.decimals | 1,024 elements | 4,739.6 | 2,647.5 | 1.79× faster |
| rint | 1,024 elements | 806.5 | 450.5 | 1.79× faster |
| deg2rad | 3 elements | 405.1 | 226.0 | 1.79× faster |
| bincount | 3 elements | 420.5 | 234.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| around.decimals | 1,024 elements | 4,733.1 | 2,624.5 | 1.80× faster |
| 2D vector addition | pre-existing rows | 433.8 | 240.4 | 1.80× faster |
| var | 1,024 elements | 13,421.7 | 7,437.6 | 1.80× faster |
| where(condition): 2d | 8 × 2 | 740.0 | 410.0 | 1.80× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 406.0 | 224.7 | 1.81× faster |
| var | 3 elements | 11,183.6 | 6,186.6 | 1.81× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 67,235.9 | 37,185.5 | 1.81× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 71,756.0 | 39,600.5 | 1.81× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,450.0 | 800.0 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,400.0 | 12,900.0 | 1.81× faster |
| 2D vector subtraction | pre-existing rows | 437.0 | 240.8 | 1.81× faster |
| 3D vector subtraction | pre-existing rows | 437.9 | 241.0 | 1.82× faster |
| Output reuse: add | 512 × 3, float64 | 1,255.1 | 690.0 | 1.82× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,170.1 | 6,690.1 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,300.0 | 12,800.5 | 1.82× faster |
| fabs | 3 elements | 466.5 | 256.0 | 1.82× faster |
| Output reuse: hypot | 512 × 3, float64 | 13,820.2 | 7,570.1 | 1.83× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 2,300.0 | 1.83× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,300.0 | 1.83× faster |
| 3D vector component-wise multiplication | pre-existing rows | 438.3 | 239.5 | 1.83× faster |
| dot | 1,024 elements | 731.5 | 399.3 | 1.83× faster |
| log2 | 1,024 elements | 5,700.6 | 3,111.5 | 1.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 2,400.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,500.0 | 3,000.0 | 1.83× faster |
| copysign | 3 elements | 462.5 | 252.0 | 1.84× faster |
| Array protocol: unpickle | 3 int64 elements | 4,966.4 | 2,700.2 | 1.84× faster |
| integer absolute | 1,024 elements, int64 | 682.1 | 370.8 | 1.84× faster |
| Output reuse: negative | 512 × 3, float64 | 940.0 | 510.0 | 1.84× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,700.0 | 12,300.0 | 1.85× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 7,200.0 | 3,900.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,950.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,800.0 | 2,600.0 | 1.85× faster |
| 2D vector component-wise multiplication | pre-existing rows | 435.6 | 235.9 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,001.0 | 12,450.5 | 1.85× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,240.0 | 670.0 | 1.85× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,700.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 5,100.0 | 2,750.0 | 1.85× faster |
| bitwise and | 1,024 elements | 723.9 | 390.2 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,000.5 | 12,900.5 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,700.5 | 5,200.0 | 1.87× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 782.8 | 419.5 | 1.87× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,335.9 | 715.8 | 1.87× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| 3D vector addition | pre-existing rows | 432.9 | 231.7 | 1.87× faster |
| integer equal | 3 elements, int64 | 402.3 | 215.3 | 1.87× faster |
| log10 | 3 elements | 514.0 | 275.0 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,150.5 | 12,900.0 | 1.87× faster |
| integer power | 1,024 elements, int64 | 2,226.7 | 1,188.8 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,000.0 | 11,200.0 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.5 | 800.0 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,000.5 | 12,250.5 | 1.88× faster |
| integer pow | 1,024 elements, int64 | 2,230.5 | 1,187.8 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 850.0 | 1.88× faster |
| Output reuse: abs | 512 × 3, float64 | 960.0 | 510.0 | 1.88× faster |
| arange | 1,024 elements | 752.1 | 399.5 | 1.88× faster |
| isscalar | 3 elements | 839.5 | 445.5 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,900.0 | 2,600.0 | 1.88× faster |
| normalize | 1,024 elements | 3,191.2 | 1,692.8 | 1.89× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,265.0 | 670.0 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,100.5 | 2,700.0 | 1.89× faster |
| logical xor | 3 elements | 420.7 | 222.6 | 1.89× faster |
| integer subtract | 1,024 elements, int64 | 733.7 | 388.1 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,850.0 | 1.89× faster |
| fromiter | 3 elements | 789.5 | 417.0 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,900.0 | 1.89× faster |
| not equal | 3 elements | 405.4 | 213.6 | 1.90× faster |
| Output reuse: isfinite | 512 × 3, float64 | 930.0 | 490.0 | 1.90× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 798.7 | 420.4 | 1.90× faster |
| integer negative | 1,024 elements, int64 | 732.4 | 385.5 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,100.5 | 11,100.0 | 1.90× faster |
| matmul | 1,024 elements | 895.6 | 471.1 | 1.90× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,255.0 | 660.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,700.0 | 5,100.5 | 1.90× faster |
| integer operator.power | 1,024 elements, int64 | 2,044.5 | 1,074.7 | 1.90× faster |
| Output reuse: divide | 8 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| isscalar | 1,024 elements | 847.0 | 444.5 | 1.91× faster |
| empty like | 3 elements | 390.0 | 204.5 | 1.91× faster |
| Output reuse: abs | 8 × 3, float64 | 515.0 | 270.0 | 1.91× faster |
| operator.xor | 1,024 elements | 752.7 | 394.6 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 840.0 | 440.0 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,500.5 | 12,300.5 | 1.91× faster |
| equal | 3 elements | 436.1 | 228.2 | 1.91× faster |
| arctan2 | 3 elements | 436.0 | 228.0 | 1.91× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,300.0 | 1.91× faster |
| integer operator.absolute | 1,024 elements, int64 | 716.2 | 373.1 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,550.5 | 10,700.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 2,600.0 | 1.92× faster |
| Arguments: argsort descending | 512 × 3, float64 | 11,945.2 | 6,210.1 | 1.92× faster |
| integer true divide | 1,024 elements, int64 | 2,457.8 | 1,277.5 | 1.92× faster |
| frombuffer.writable | 3 elements | 330.0 | 171.5 | 1.92× faster |
| invert | 1,024 elements | 648.2 | 336.8 | 1.92× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 2,700.0 | 1.93× faster |
| arcsin | 3 elements | 461.0 | 239.0 | 1.93× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.5 | 700.0 | 1.93× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 580.0 | 300.0 | 1.93× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 600.0 | 310.0 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,050.5 | 2,600.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,800.5 | 10,700.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,250.0 | 2,700.0 | 1.94× faster |
| integer add | 1,024 elements, int64 | 738.6 | 379.6 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,900.0 | 1.95× faster |
| integer abs | 1,024 elements, int64 | 772.3 | 396.5 | 1.95× faster |
| rint | 3 elements | 455.0 | 233.5 | 1.95× faster |
| radians | 3 elements | 430.0 | 220.5 | 1.95× faster |
| Output reuse: round | 512 × 3, float64 | 2,070.0 | 1,060.1 | 1.95× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 840.0 | 430.0 | 1.95× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 840.0 | 430.0 | 1.95× faster |
| integer divide | 1,024 elements, int64 | 2,496.8 | 1,277.1 | 1.96× faster |
| Output reuse: log2 | 512 × 3, float64 | 8,295.1 | 4,240.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,400.0 | 5,300.0 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 2,700.0 | 1.96× faster |
| Output reuse: sign | 8 × 3, float64 | 530.0 | 270.0 | 1.96× faster |
| Output reuse: isnan | 8 × 3, float64 | 530.0 | 270.0 | 1.96× faster |
| Output reuse: isfinite | 8 × 3, float64 | 530.0 | 270.0 | 1.96× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,730.1 | 1,390.0 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,800.0 | 1.96× faster |
| arcsinh | 3 elements | 519.0 | 264.0 | 1.97× faster |
| linalg.norm | 1,024 elements | 1,861.5 | 945.9 | 1.97× faster |
| log1p | 1,024 elements | 6,901.6 | 3,504.5 | 1.97× faster |
| log | 3 elements | 484.5 | 246.0 | 1.97× faster |
| frombuffer | 1,024 elements | 343.5 | 174.0 | 1.97× faster |
| logical or | 3 elements | 428.7 | 217.0 | 1.98× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,690.1 | 1,360.0 | 1.98× faster |
| frombuffer | 3 elements | 343.5 | 173.5 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,000.0 | 10,100.0 | 1.98× faster |
| ndim | 1,024 elements | 270.5 | 136.5 | 1.98× faster |
| integer operator.add | 1,024 elements, int64 | 756.1 | 381.4 | 1.98× faster |
| expm1 | 1,024 elements | 5,564.1 | 2,803.5 | 1.98× faster |
| ndim | 3 elements | 271.5 | 136.5 | 1.99× faster |
| Output reuse: stack | 512 × 3, float64 | 8,140.1 | 4,080.0 | 2.00× faster |
| empty like | 1,024 elements | 426.0 | 213.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,200.0 | 1,100.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 600.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 750.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,800.0 | 2,400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 800.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 2,900.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 350.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 500.0 | 250.0 | 2.00× faster |
| Output reuse: subtract | 8 × 3, float64 | 780.0 | 390.0 | 2.00× faster |
| Output reuse: multiply | 8 × 3, float64 | 800.0 | 400.0 | 2.00× faster |
| negative | 1,024 elements | 664.7 | 332.1 | 2.00× faster |
| integer operator.negative | 1,024 elements, int64 | 658.0 | 328.4 | 2.00× faster |
| integer positive | 3 elements, int64 | 408.4 | 203.8 | 2.00× faster |
| Array method: flatten | 1,024 elements | 499.9 | 249.2 | 2.01× faster |
| integer operator.subtract | 1,024 elements, int64 | 751.7 | 374.7 | 2.01× faster |
| arctan | 1,024 elements | 6,721.6 | 3,350.0 | 2.01× faster |
| integer not equal | 3 elements, int64 | 452.1 | 225.2 | 2.01× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,182.7 | 4,073.0 | 2.01× faster |
| floor | 3 elements | 411.4 | 204.6 | 2.01× faster |
| integer minimum | 3 elements, int64 | 407.7 | 202.6 | 2.01× faster |
| Array method: copy | 1,024 elements | 487.8 | 242.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,150.5 | 9,500.5 | 2.02× faster |
| exp | 3 elements | 473.0 | 234.5 | 2.02× faster |
| fmin | 3 elements | 532.0 | 263.5 | 2.02× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,250.0 | 2,600.0 | 2.02× faster |
| Output reuse: add | 8 × 3, float64 | 810.0 | 400.0 | 2.02× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,200.0 | 7,500.0 | 2.03× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,498.9 | 1,231.7 | 2.03× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,450.0 | 1,700.0 | 2.03× faster |
| Arguments: take clip | 8 × 3, float64 | 1,360.0 | 670.0 | 2.03× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,100.0 | 9,900.0 | 2.03× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,750.5 | 4,800.0 | 2.03× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,900.0 | 2,900.0 | 2.03× faster |
| greater | 3 elements | 454.4 | 223.3 | 2.03× faster |
| squeeze | 1 × 16 × 64 | 372.5 | 183.0 | 2.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 8,100.0 | 2.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 7,900.0 | 2.04× faster |
| Output reuse: floor | 8 × 3, float64 | 530.0 | 260.0 | 2.04× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,825.0 | 1,385.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,800.0 | 4,800.0 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,400.0 | 2.04× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,300.0 | 2.04× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,390.0 | 680.0 | 2.04× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.5 | 2,200.5 | 2.05× faster |
| logical or | 1,024 elements | 1,607.4 | 785.3 | 2.05× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,510.1 | 2,200.0 | 2.05× faster |
| 3D vector component-wise division | pre-existing rows | 426.0 | 207.3 | 2.05× faster |
| repeat | 1,024 elements | 2,832.0 | 1,378.0 | 2.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,500.0 | 10,450.5 | 2.06× faster |
| expm1 | 3 elements | 484.5 | 235.5 | 2.06× faster |
| Output reuse: sqrt | 8 × 3, float64 | 515.1 | 250.0 | 2.06× faster |
| integer less | 3 elements, int64 | 392.4 | 190.4 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,200.0 | 9,300.5 | 2.06× faster |
| integer pow | 3 elements, int64 | 434.2 | 210.2 | 2.07× faster |
| bitwise invert | 1,024 elements | 627.8 | 303.6 | 2.07× faster |
| 2D vector component-wise division | pre-existing rows | 422.2 | 204.1 | 2.07× faster |
| integer less equal | 3 elements, int64 | 398.0 | 192.4 | 2.07× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,100.0 | 10,200.0 | 2.07× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,490.0 | 720.0 | 2.07× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 700.0 | 2.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 16,600.0 | 8,000.0 | 2.08× faster |
| diagonal | 1 × 3 | 916.5 | 441.5 | 2.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,800.0 | 5,200.0 | 2.08× faster |
| integer greater | 3 elements, int64 | 406.7 | 195.7 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,950.0 | 1,900.0 | 2.08× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,480.0 | 710.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 2,300.0 | 2.09× faster |
| sinh | 3 elements | 547.5 | 262.0 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,200.0 | 2.09× faster |
| sqrt out | 8 elements | 460.0 | 220.0 | 2.09× faster |
| cos | 3 elements | 385.9 | 184.2 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 2,100.0 | 2.10× faster |
| right shift | 3 elements | 401.3 | 191.5 | 2.10× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 36,225.4 | 17,280.2 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,500.0 | 9,300.0 | 2.10× faster |
| integer multiply | 3 elements, int64 | 401.6 | 191.5 | 2.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,050.0 | 500.0 | 2.10× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,200.0 | 2,000.0 | 2.10× faster |
| integer floor divide | 3 elements, int64 | 415.5 | 197.7 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,600.0 | 9,800.0 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,600.0 | 9,800.0 | 2.10× faster |
| isinf | 3 elements | 459.5 | 218.5 | 2.10× faster |
| fmin.different | 3 elements | 447.5 | 212.5 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,500.5 | 11,600.0 | 2.11× faster |
| integer greater equal | 3 elements, int64 | 408.6 | 193.4 | 2.11× faster |
| Output reuse: log | 512 × 3, float64 | 7,865.1 | 3,720.1 | 2.11× faster |
| bitwise and | 3 elements | 403.9 | 191.0 | 2.11× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,800.0 | 12,200.0 | 2.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.5 | 2,600.0 | 2.12× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| Array method: astype | 3 elements | 410.4 | 193.6 | 2.12× faster |
| Output reuse: positive | 8 × 3, float64 | 530.0 | 250.0 | 2.12× faster |
| Output reuse: ceil | 8 × 3, float64 | 530.0 | 250.0 | 2.12× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 609.5 | 287.5 | 2.12× faster |
| left shift | 3 elements | 391.9 | 184.6 | 2.12× faster |
| ceil | 3 elements | 411.4 | 193.7 | 2.12× faster |
| tan | 3 elements | 420.1 | 197.7 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 800.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.5 | 800.0 | 2.13× faster |
| copy | 3 elements | 546.5 | 257.0 | 2.13× faster |
| fmax | 3 elements | 549.0 | 258.0 | 2.13× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,750.0 | 12,100.0 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,800.0 | 9,300.0 | 2.13× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,701.0 | 11,600.0 | 2.13× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,150.0 | 540.0 | 2.13× faster |
| arange | 3 elements | 460.9 | 216.3 | 2.13× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 37,220.5 | 17,450.2 | 2.13× faster |
| size | 3 elements | 311.5 | 146.0 | 2.13× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,550.5 | 2,600.0 | 2.13× faster |
| bitwise or | 3 elements | 407.6 | 190.9 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,200.0 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,700.0 | 2,200.0 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,700.0 | 2,200.0 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,350.5 | 2,500.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| Arguments: tobytes order | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.5 | 700.0 | 2.14× faster |
| integer add | 3 elements, int64 | 398.5 | 185.9 | 2.14× faster |
| bitwise not | 1,024 elements | 641.4 | 299.1 | 2.14× faster |
| arctan | 3 elements | 525.5 | 245.0 | 2.14× faster |
| maximum | 3 elements | 428.6 | 199.8 | 2.15× faster |
| less | 3 elements | 410.2 | 191.1 | 2.15× faster |
| Array protocol: pickle | 3 int64 elements | 7,496.2 | 3,487.6 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.5 | 2,000.0 | 2.15× faster |
| arccos | 3 elements | 394.2 | 183.2 | 2.15× faster |
| Output reuse: left shift | 8 × 3, int64 | 840.0 | 390.0 | 2.15× faster |
| integer mod | 3 elements, int64 | 453.1 | 210.3 | 2.15× faster |
| bitwise xor | 3 elements | 418.2 | 194.1 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 2,550.0 | 2.16× faster |
| log2 | 3 elements | 498.5 | 231.0 | 2.16× faster |
| operator.divmod | 3 elements | 1,039.1 | 481.3 | 2.16× faster |
| integer subtract | 3 elements, int64 | 404.2 | 187.2 | 2.16× faster |
| Output reuse: isinf | 8 × 3, float64 | 540.0 | 250.0 | 2.16× faster |
| Output reuse: fabs | 8 × 3, float64 | 540.0 | 250.0 | 2.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,400.5 | 2,500.0 | 2.16× faster |
| integer maximum | 3 elements, int64 | 441.6 | 204.1 | 2.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 910.0 | 420.0 | 2.17× faster |
| squared length | 1,024 elements | 867.7 | 399.6 | 2.17× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,400.5 | 24,101.0 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| integer divmod | 3 elements, int64 | 969.4 | 444.6 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 52,601.0 | 24,100.0 | 2.18× faster |
| interp.periodic | 1,024 elements | 38,436.0 | 17,596.7 | 2.18× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,601.0 | 7,600.0 | 2.18× faster |
| log | 1,024 elements | 6,036.1 | 2,760.5 | 2.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,600.0 | 2.19× faster |
| hypot | 3 elements | 477.1 | 217.0 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,500.0 | 2,500.5 | 2.20× faster |
| diagonal | 32 × 32 | 969.0 | 440.5 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,200.0 | 1,000.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| Output reuse: concatenate | 8 × 3, float64 | 990.1 | 450.0 | 2.20× faster |
| sin | 3 elements | 438.9 | 199.2 | 2.20× faster |
| Output reuse: negative | 8 × 3, float64 | 540.0 | 245.0 | 2.20× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 700.0 | 2.21× faster |
| isfinite | 3 elements | 474.0 | 214.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,050.5 | 12,200.0 | 2.22× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,300.0 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,000.0 | 450.5 | 2.22× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,000.0 | 900.0 | 2.22× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| random.randint | 1,024 elements | 13,669.7 | 6,146.6 | 2.22× faster |
| integer operator.invert | 1,024 elements, int64 | 675.3 | 303.5 | 2.23× faster |
| sign | 3 elements | 394.3 | 177.2 | 2.23× faster |
| Output reuse: log1p | 512 × 3, float64 | 11,030.2 | 4,950.0 | 2.23× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,610.1 | 1,170.0 | 2.23× faster |
| absolute | 1,024 elements | 705.0 | 316.0 | 2.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,901.0 | 11,600.5 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,201.0 | 8,150.5 | 2.23× faster |
| invert | 3 elements | 381.5 | 170.8 | 2.23× faster |
| logical and | 3 elements | 425.4 | 190.2 | 2.24× faster |
| integer power | 3 elements, int64 | 471.6 | 210.8 | 2.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,300.0 | 4,600.0 | 2.24× faster |
| isnan | 3 elements | 416.5 | 186.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 2,500.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 2,500.0 | 2.24× faster |
| minimum | 3 elements | 426.0 | 189.7 | 2.25× faster |
| squared distance | 1,024 elements | 2,054.3 | 914.6 | 2.25× faster |
| integer abs | 3 elements, int64 | 399.9 | 178.0 | 2.25× faster |
| arcsin | 1,024 elements | 6,747.1 | 3,002.5 | 2.25× faster |
| inner | 1,024 elements | 964.0 | 428.5 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 800.0 | 2.25× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,620.0 | 720.0 | 2.25× faster |
| bitwise invert | 3 elements | 376.1 | 167.0 | 2.25× faster |
| integer remainder | 3 elements, int64 | 457.3 | 203.0 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,950.5 | 10,600.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,650.0 | 2,500.0 | 2.26× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 2,300.0 | 2.26× faster |
| column stack | 1,024 elements | 3,099.5 | 1,367.5 | 2.27× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 750.0 | 2.27× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 750.0 | 2.27× faster |
| less equal | 3 elements | 430.8 | 189.9 | 2.27× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,560.1 | 2,450.0 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,850.0 | 2.27× faster |
| integer absolute | 3 elements, int64 | 365.9 | 160.7 | 2.28× faster |
| operator.right shift | 3 elements | 455.6 | 199.5 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 700.5 | 2.28× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,300.5 | 4,500.5 | 2.29× faster |
| arcsinh | 1,024 elements | 19,101.3 | 8,330.6 | 2.29× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,200.0 | 7,500.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,850.5 | 2,550.0 | 2.29× faster |
| abs | 1,024 elements | 689.4 | 300.4 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,450.0 | 1,500.0 | 2.30× faster |
| signbit | 3 elements | 466.5 | 202.5 | 2.30× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 17,750.5 | 7,700.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,950.0 | 12,100.0 | 2.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,850.0 | 800.0 | 2.31× faster |
| operator.matmul | 1,024 elements | 939.0 | 406.0 | 2.31× faster |
| Output reuse: take | 8 × 3, float64 | 2,130.0 | 920.0 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,200.0 | 2.32× faster |
| Output reuse: clip | 512 × 3, float64 | 3,635.1 | 1,565.0 | 2.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,400.0 | 10,501.0 | 2.32× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 16,500.0 | 7,100.0 | 2.32× faster |
| bitwise not | 3 elements | 389.2 | 167.0 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,850.5 | 9,800.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| Output reuse: right shift | 8 × 3, int64 | 840.0 | 360.0 | 2.33× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,680.0 | 720.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,600.5 | 4,100.0 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,901.0 | 10,200.5 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,450.5 | 10,000.0 | 2.35× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,451.0 | 10,000.0 | 2.35× faster |
| array split | 1,024 elements | 9,201.6 | 3,922.6 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 2,300.0 | 2.35× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 635.0 | 270.0 | 2.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,700.0 | 2.35× faster |
| integer operator.power | 3 elements, int64 | 449.3 | 190.8 | 2.35× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,060.0 | 450.0 | 2.36× faster |
| Output reuse: vecdot | 8 × 3, float64 | 990.0 | 420.0 | 2.36× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,900.0 | 3,350.0 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,900.0 | 2,500.0 | 2.36× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 6,800.0 | 2.37× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| Array method: all | 1,024 elements | 1,668.0 | 703.7 | 2.37× faster |
| 2D vector absolute value | pre-existing rows | 385.8 | 162.6 | 2.37× faster |
| greater equal | 3 elements | 554.1 | 233.5 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,100.0 | 2.38× faster |
| Output reuse: invert | 8 × 3, int64 | 500.0 | 210.0 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,700.0 | 3,650.0 | 2.38× faster |
| random.rand | 3 elements | 706.0 | 296.0 | 2.39× faster |
| positive | 3 elements | 439.9 | 184.4 | 2.39× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,901.0 | 7,500.0 | 2.39× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.5 | 1,800.0 | 2.39× faster |
| logical not | 3 elements | 405.8 | 169.3 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,850.0 | 1,600.5 | 2.41× faster |
| absolute | 3 elements | 385.2 | 160.1 | 2.41× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| in-place mod | 1,024 elements | 8,200.0 | 3,400.0 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,700.0 | 3,600.0 | 2.42× faster |
| sqrt | 3 elements | 389.9 | 161.3 | 2.42× faster |
| argmax | 1,024 elements | 1,628.5 | 673.5 | 2.42× faster |
| integer negative | 3 elements, int64 | 412.3 | 170.4 | 2.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,350.5 | 9,650.5 | 2.42× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,640.0 | 1,090.0 | 2.42× faster |
| exp | 1,024 elements | 5,604.6 | 2,314.0 | 2.42× faster |
| 3D vector absolute value | pre-existing rows | 388.8 | 160.2 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| integer operator.multiply | 3 elements, int64 | 450.5 | 184.2 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,901.0 | 2,000.0 | 2.45× faster |
| integer operator.not equal | 3 elements, int64 | 460.5 | 187.6 | 2.45× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 700.0 | 285.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,650.5 | 2,300.0 | 2.46× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,605.1 | 2,280.0 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,300.5 | 11,100.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,600.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 2,600.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,600.0 | 2.46× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,050.5 | 2,050.0 | 2.46× faster |
| log1p | 3 elements | 528.5 | 214.5 | 2.46× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 690.1 | 280.0 | 2.46× faster |
| integer operator.equal | 3 elements, int64 | 460.4 | 186.8 | 2.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,900.0 | 3,200.0 | 2.47× faster |
| abs | 3 elements | 396.0 | 160.4 | 2.47× faster |
| integer operator.greater equal | 3 elements, int64 | 461.5 | 186.9 | 2.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,700.0 | 2.47× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,260.1 | 510.0 | 2.47× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,900.0 | 3,600.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,900.0 | 4,000.0 | 2.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.5 | 2,300.5 | 2.48× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 2,300.0 | 2.48× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,300.0 | 9,800.5 | 2.48× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 2,500.0 | 2.48× faster |
| split | 1,024 elements | 10,218.6 | 4,120.1 | 2.48× faster |
| integer operator.remainder | 3 elements, int64 | 471.4 | 190.0 | 2.48× faster |
| integer operator.bitwise and | 3 elements, int64 | 458.1 | 184.5 | 2.48× faster |
| integer operator.less | 3 elements, int64 | 466.3 | 187.5 | 2.49× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,380.1 | 3,770.1 | 2.49× faster |
| 3D vector unary plus | pre-existing rows | 410.3 | 164.9 | 2.49× faster |
| 2D vector unary plus | pre-existing rows | 410.5 | 164.9 | 2.49× faster |
| integer operator.less equal | 3 elements, int64 | 469.6 | 188.1 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,000.0 | 800.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,400.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.5 | 1,400.0 | 2.50× faster |
| copy | 1,024 elements | 857.0 | 342.0 | 2.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,800.0 | 5,100.0 | 2.51× faster |
| size | 1,024 elements | 364.0 | 145.0 | 2.51× faster |
| divmod | 3 elements | 1,011.4 | 402.8 | 2.51× faster |
| operator.xor | 3 elements | 469.1 | 186.8 | 2.51× faster |
| cumprod | 1,024 elements | 5,557.7 | 2,210.0 | 2.51× faster |
| integer operator.greater | 3 elements, int64 | 473.1 | 188.0 | 2.52× faster |
| Arguments: interp period | 512 elements | 17,375.3 | 6,900.0 | 2.52× faster |
| Output reuse: hypot | 8 × 3, float64 | 970.0 | 385.1 | 2.52× faster |
| result type | 1,024 elements | 279.9 | 111.1 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,800.5 | 1,900.0 | 2.53× faster |
| Arguments: index range | 512 × 3, float64 | 28,125.4 | 11,125.2 | 2.53× faster |
| operator.left shift | 3 elements | 470.5 | 186.1 | 2.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| copysign | 1,024 elements | 1,387.0 | 547.5 | 2.53× faster |
| arccos | 1,024 elements | 6,793.0 | 2,680.8 | 2.53× faster |
| operator.floordiv | 3 elements | 493.6 | 194.6 | 2.54× faster |
| integer operator.bitwise or | 3 elements, int64 | 468.7 | 184.4 | 2.54× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,079.6 | 424.4 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,350.0 | 2,100.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,000.0 | 2.55× faster |
| reshape | 1,024 elements | 830.5 | 325.5 | 2.55× faster |
| result type | 3 elements | 278.4 | 108.8 | 2.56× faster |
| nonzero | 3 elements | 704.0 | 275.0 | 2.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,750.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,250.5 | 9,400.5 | 2.58× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,180.1 | 845.0 | 2.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,000.0 | 3,100.0 | 2.58× faster |
| integer remainder | 1,024 elements, int64 | 8,389.6 | 3,248.2 | 2.58× faster |
| integer operator.subtract | 3 elements, int64 | 454.2 | 175.7 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,100.0 | 9,700.5 | 2.59× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| sin out | 512 elements | 3,520.1 | 1,360.0 | 2.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 2,200.0 | 2.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 2,200.0 | 2.59× faster |
| negative | 3 elements | 416.5 | 160.5 | 2.60× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,050.5 | 3,100.0 | 2.60× faster |
| integer operator.absolute | 3 elements, int64 | 417.1 | 160.6 | 2.60× faster |
| integer mod | 1,024 elements, int64 | 8,813.5 | 3,391.6 | 2.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,470.0 | 950.0 | 2.60× faster |
| Output reuse: arctan | 512 × 3, float64 | 9,830.1 | 3,770.0 | 2.61× faster |
| column stack | 3 elements | 1,945.5 | 745.5 | 2.61× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,400.0 | 5,900.5 | 2.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,700.0 | 1,800.0 | 2.61× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,690.1 | 1,030.0 | 2.61× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 650.5 | 2.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 650.0 | 2.62× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,882.1 | 3,013.7 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,450.5 | 1,700.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,401.0 | 9,700.5 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 5,500.0 | 2,100.0 | 2.62× faster |
| array split | 3 elements | 8,253.6 | 3,149.5 | 2.62× faster |
| Output reuse: arcsin | 512 × 3, float64 | 10,315.1 | 3,930.1 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,500.5 | 4,000.5 | 2.62× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,250.0 | 2,000.0 | 2.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| integer operator.add | 3 elements, int64 | 456.0 | 173.7 | 2.63× faster |
| integer operator.positive | 3 elements, int64 | 424.0 | 161.5 | 2.63× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,950.5 | 3,400.0 | 2.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 2,200.0 | 2.64× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,720.0 | 650.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,850.5 | 4,100.0 | 2.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,900.0 | 6,000.0 | 2.65× faster |
| bool | scalar 3 | 307.5 | 116.0 | 2.65× faster |
| bool | scalar 1,024 | 314.5 | 118.5 | 2.65× faster |
| shape | 1,024 elements | 301.5 | 113.5 | 2.66× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place right shift | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| Output reuse: minimum | 8 × 3, float64 | 800.0 | 300.0 | 2.67× faster |
| prod | 1,024 elements | 2,981.5 | 1,114.0 | 2.68× faster |
| where | 1,024 elements | 1,825.1 | 681.6 | 2.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,400.0 | 7,600.0 | 2.68× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,400.0 | 7,600.0 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 5,100.5 | 1,900.0 | 2.68× faster |
| in-place floor divide | 1,024 elements | 2,150.0 | 800.0 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,850.0 | 1,800.0 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,600.0 | 6,900.0 | 2.70× faster |
| Output reuse: take | 512 × 3, float64 | 4,260.1 | 1,580.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,000.0 | 2.70× faster |
| Output reuse: maximum | 8 × 3, float64 | 810.0 | 300.0 | 2.70× faster |
| integer operator.negative | 3 elements, int64 | 439.5 | 162.4 | 2.71× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,300.0 | 480.0 | 2.71× faster |
| integer operator.invert | 3 elements, int64 | 435.4 | 160.6 | 2.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,350.0 | 1,600.5 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,600.5 | 9,050.5 | 2.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,700.5 | 3,200.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.5 | 1,800.0 | 2.72× faster |
| unravel index | 3 elements | 919.0 | 336.5 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,400.5 | 7,100.0 | 2.73× faster |
| Array method: sum | 1,024 elements | 941.0 | 343.8 | 2.74× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 740.0 | 270.0 | 2.74× faster |
| Output reuse: arccos | 512 × 3, float64 | 10,115.1 | 3,690.1 | 2.74× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,650.0 | 600.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.5 | 2,000.0 | 2.75× faster |
| integer divmod | 1,024 elements, int64 | 9,445.1 | 3,428.7 | 2.75× faster |
| transpose | 1 × 3 | 539.0 | 195.0 | 2.76× faster |
| transpose | 16 × 64 | 539.0 | 194.5 | 2.77× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,220.1 | 800.0 | 2.78× faster |
| Output reuse: cos | 512 × 3, float64 | 9,420.2 | 3,390.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 2,050.0 | 2.78× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 2,550.0 | 2.78× faster |
| vstack | 1,024 elements | 2,994.5 | 1,075.0 | 2.79× faster |
| where(condition): 2d | 512 × 2 | 8,500.1 | 3,050.0 | 2.79× faster |
| reshape | 3 elements | 819.5 | 294.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 3D vector negation | pre-existing rows | 445.8 | 159.1 | 2.80× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,104.1 | 393.6 | 2.81× faster |
| sin | 1,024 elements | 6,662.6 | 2,371.4 | 2.81× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 31,815.5 | 11,320.2 | 2.81× faster |
| operator.divmod | 1,024 elements | 9,678.6 | 3,428.2 | 2.82× faster |
| 2D vector negation | pre-existing rows | 437.7 | 154.7 | 2.83× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,935.1 | 1,390.0 | 2.83× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,360.0 | 1,540.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| log10 | 1,024 elements | 8,789.1 | 3,101.0 | 2.83× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,730.0 | 610.0 | 2.84× faster |
| array equiv | 1,024 elements | 2,646.0 | 931.0 | 2.84× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 17,650.5 | 6,200.0 | 2.85× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,900.5 | 9,800.0 | 2.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,450.0 | 1,200.0 | 2.88× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,750.5 | 2,000.0 | 2.88× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 16,415.2 | 5,705.0 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,951.0 | 9,700.0 | 2.88× faster |
| cos | 1,024 elements | 6,869.1 | 2,383.6 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.5 | 1,700.0 | 2.88× faster |
| integer true divide | 3 elements, int64 | 920.8 | 319.3 | 2.88× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| Output reuse: fmin | 8 × 3, float64 | 810.0 | 280.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| rad2deg | 1,024 elements | 1,942.5 | 670.2 | 2.90× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 474.5 | 163.5 | 2.90× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,120.0 | 730.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 2,400.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 2,400.0 | 2.92× faster |
| integer divide | 3 elements, int64 | 927.1 | 317.4 | 2.92× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,010.0 | 1,030.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,200.5 | 9,300.0 | 2.92× faster |
| diag | 3 elements | 1,334.0 | 456.0 | 2.93× faster |
| Array method: max | 3 elements | 673.2 | 229.9 | 2.93× faster |
| vstack | 3 elements | 2,270.5 | 775.0 | 2.93× faster |
| Array method: min | 3 elements | 677.8 | 231.1 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,500.0 | 2.93× faster |
| nonzero | 1,024 elements | 3,268.5 | 1,113.5 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,351.0 | 9,300.0 | 2.94× faster |
| array equal | 1,024 elements | 2,208.0 | 750.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,350.0 | 2,150.0 | 2.95× faster |
| integer operator.positive | 1,024 elements, int64 | 687.9 | 232.8 | 2.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 2,400.0 | 2.96× faster |
| split | 3 elements | 9,241.6 | 3,121.0 | 2.96× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,350.0 | 2.96× faster |
| Output reuse: exp | 512 × 3, float64 | 8,470.1 | 2,850.0 | 2.97× faster |
| operator.floordiv | 1,024 elements | 7,941.1 | 2,667.6 | 2.98× faster |
| round.decimals | 3 elements | 3,269.0 | 1,094.5 | 2.99× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 25,401.0 | 8,500.0 | 2.99× faster |
| Array method: prod | 3 elements | 833.0 | 278.5 | 2.99× faster |
| diag | 32 elements | 1,623.5 | 542.0 | 3.00× faster |
| nanmin | 1,024 elements, finite/NaN | 4,003.0 | 1,335.0 | 3.00× faster |
| integer floor divide | 1,024 elements, int64 | 8,193.7 | 2,732.2 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| nanmax | 1,024 elements, finite/NaN | 4,161.6 | 1,387.0 | 3.00× faster |
| count nonzero | 3 elements | 411.5 | 137.0 | 3.00× faster |
| degrees | 1,024 elements | 1,819.5 | 605.1 | 3.01× faster |
| eye | 2 × 2 | 1,237.0 | 410.5 | 3.01× faster |
| shape | 3 elements | 344.5 | 114.0 | 3.02× faster |
| Output reuse: sin | 512 × 3, float64 | 9,890.1 | 3,265.1 | 3.03× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,760.0 | 580.0 | 3.03× faster |
| Output reuse: fmax | 8 × 3, float64 | 820.0 | 270.0 | 3.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| around.decimals | 3 elements | 3,278.0 | 1,074.5 | 3.05× faster |
| interp.unordered | 3 elements | 877.0 | 287.0 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,850.5 | 1,900.0 | 3.08× faster |
| integer operator.true divide | 3 elements, int64 | 926.8 | 300.2 | 3.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| distance | 1,024 elements | 2,842.0 | 919.4 | 3.09× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,050.0 | 6,800.0 | 3.10× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,950.1 | 950.1 | 3.11× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,950.5 | 1,900.0 | 3.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,200.0 | 700.0 | 3.14× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 700.0 | 3.14× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,400.0 | 6,800.0 | 3.15× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,860.0 | 590.0 | 3.15× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 1,300.0 | 3.15× faster |
| interp | 3 elements | 947.5 | 300.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| isneginf | 1,024 elements | 2,148.0 | 670.0 | 3.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,900.0 | 3.21× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,280.0 | 710.0 | 3.21× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,600.0 | 2,050.0 | 3.22× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,680.0 | 1,760.0 | 3.23× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,700.0 | 3.24× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,395.0 | 740.0 | 3.24× faster |
| fliplr | 3 elements | 478.0 | 147.5 | 3.24× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,850.2 | 4,270.1 | 3.24× faster |
| fliplr | 1,024 elements | 479.0 | 147.5 | 3.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 400.0 | 3.25× faster |
| Output reuse: copysign | 8 × 3, float64 | 780.0 | 240.0 | 3.25× faster |
| Output reuse: equal | 8 × 3, float64 | 780.0 | 240.0 | 3.25× faster |
| searchsorted | 1,024 elements | 13,829.2 | 4,247.6 | 3.26× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 756.1 | 231.7 | 3.26× faster |
| integer positive | 1,024 elements, int64 | 837.5 | 256.4 | 3.27× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 1,800.0 | 3.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,900.0 | 1,800.0 | 3.28× faster |
| sort | 3 elements, non-monotonic | 1,030.0 | 314.0 | 3.28× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,300.0 | 700.0 | 3.29× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,300.0 | 700.0 | 3.29× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,300.0 | 700.0 | 3.29× faster |
| int64 | scalar 3 | 384.5 | 117.0 | 3.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| Output reuse: round | 8 × 3, float64 | 1,485.0 | 450.0 | 3.30× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.5 | 1,300.0 | 3.31× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 21,050.0 | 6,350.5 | 3.31× faster |
| array equiv | 3 elements | 2,011.0 | 606.5 | 3.32× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 929.5 | 279.1 | 3.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,950.0 | 3.33× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,000.0 | 600.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,047.0 | 313.4 | 3.34× faster |
| Output reuse: less equal | 8 × 3, float64 | 770.0 | 230.0 | 3.35× faster |
| Array method: any | 3 elements | 1,438.5 | 429.5 | 3.35× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| int64 | scalar 1,024 | 398.0 | 118.0 | 3.37× faster |
| Output reuse: not equal | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| Output reuse: less | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| Output reuse: greater | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 974.3 | 286.6 | 3.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,300.0 | 3,900.0 | 3.41× faster |
| isposinf | 1,024 elements | 2,651.0 | 776.5 | 3.41× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 977.1 | 286.0 | 3.42× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,069.7 | 312.7 | 3.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| intp | scalar 3 | 400.5 | 117.0 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,400.0 | 4,200.0 | 3.43× faster |
| Output reuse: positive | 512 × 3, float64 | 1,200.0 | 350.0 | 3.43× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,710.0 | 790.0 | 3.43× faster |
| Output reuse: greater equal | 8 × 3, float64 | 790.0 | 230.0 | 3.43× faster |
| rollaxis | 1 × 3 | 895.5 | 260.5 | 3.44× faster |
| Array protocol: iter | 3 int64 elements | 780.3 | 226.6 | 3.44× faster |
| flatnonzero | 1,024 elements | 4,009.1 | 1,163.5 | 3.45× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,500.0 | 3.47× faster |
| ptp | 1,024 elements | 3,189.0 | 919.0 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,350.0 | 3.48× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,775.1 | 1,370.0 | 3.49× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 979.2 | 280.1 | 3.50× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 400.0 | 3.50× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,705.0 | 770.0 | 3.51× faster |
| Output reuse: stack | 8 × 3, float64 | 3,240.1 | 920.0 | 3.52× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,260.1 | 2,900.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,800.0 | 2,200.0 | 3.55× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.5 | 1,100.0 | 3.55× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,550.5 | 1,000.0 | 3.55× faster |
| stack | 1,024 elements | 3,654.0 | 1,028.7 | 3.55× faster |
| eye | 32 × 32 | 1,688.0 | 475.0 | 3.55× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,450.1 | 970.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,550.5 | 3,800.0 | 3.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,650.0 | 4,100.0 | 3.57× faster |
| intp | scalar 1,024 | 398.5 | 111.5 | 3.57× faster |
| diff | 1,024 elements | 3,457.0 | 966.0 | 3.58× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,200.0 | 3.58× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,620.0 | 1,010.0 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,700.0 | 4,100.0 | 3.59× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,054.1 | 293.8 | 3.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,850.5 | 1,350.5 | 3.59× faster |
| argmin | 1,024 elements | 1,614.0 | 449.0 | 3.59× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,038.0 | 288.5 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,000.1 | 1,375.0 | 3.64× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,550.0 | 700.0 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,500.0 | 3,700.0 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,500.0 | 3,700.0 | 3.65× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,650.5 | 1,000.0 | 3.65× faster |
| outer | 1,024 elements | 12,667.7 | 3,469.5 | 3.65× faster |
| count nonzero | 1,024 elements | 952.5 | 260.5 | 3.66× faster |
| tan | 1,024 elements | 9,511.6 | 2,600.5 | 3.66× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 15,000.0 | 4,100.0 | 3.66× faster |
| Output reuse: tan | 512 × 3, float64 | 12,075.2 | 3,300.0 | 3.66× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,650.5 | 4,000.0 | 3.66× faster |
| matmul | 3 elements | 778.9 | 212.6 | 3.66× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 945.5 | 257.7 | 3.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 5,900.0 | 1,600.0 | 3.69× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 981.6 | 265.8 | 3.69× faster |
| ix  | 3 elements | 3,309.7 | 894.6 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,350.5 | 3,600.0 | 3.71× faster |
| in-place bitwise or | 1,024 elements | 1,300.0 | 350.0 | 3.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,850.0 | 1,305.0 | 3.72× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,340.0 | 360.0 | 3.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,200.0 | 2,200.0 | 3.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,500.0 | 3.73× faster |
| array equal | 3 elements | 1,744.5 | 466.5 | 3.74× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,350.0 | 360.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.5 | 800.0 | 3.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,150.5 | 3,500.0 | 3.76× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,300.0 | 3.77× faster |
| variable-count repeat | 512 elements, float64, contiguous | 13,950.0 | 3,700.0 | 3.77× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,340.0 | 355.0 | 3.77× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 4,160.1 | 1,100.0 | 3.78× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,750.0 | 3,900.0 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,600.0 | 4,100.0 | 3.80× faster |
| variable-count repeat | 512 elements, int64, contiguous | 13,700.0 | 3,600.5 | 3.81× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,069.3 | 280.3 | 3.81× faster |
| Output reuse: cumsum | 512 × 3, float64 | 9,675.2 | 2,535.0 | 3.82× faster |
| Array protocol: reversed | 1,024 int64 elements | 41,284.6 | 10,815.2 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,750.5 | 3,600.0 | 3.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,200.0 | 3.83× faster |
| stack | 3 elements | 2,773.4 | 722.3 | 3.84× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,550.1 | 1,965.0 | 3.84× faster |
| frombuffer.offset | 1,024 elements | 707.0 | 184.0 | 3.84× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,064.5 | 276.4 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,100.0 | 3,400.0 | 3.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,100.5 | 3,400.0 | 3.85× faster |
| rollaxis | 16 × 64 | 850.0 | 220.5 | 3.85× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,780.0 | 980.0 | 3.86× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 4,205.1 | 1,090.1 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,750.5 | 3,300.0 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,650.5 | 4,050.0 | 3.86× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,700.0 | 3,800.0 | 3.87× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,755.0 | 970.1 | 3.87× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 800.0 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,950.5 | 3,600.0 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,350.0 | 3,700.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,800.0 | 3,300.0 | 3.88× faster |
| frombuffer.offset | 3 elements | 697.5 | 179.0 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,600.5 | 4,000.0 | 3.90× faster |
| ravel multi index | 3 elements | 1,044.5 | 267.5 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,100.0 | 3.91× faster |
| positive | 1,024 elements | 1,098.6 | 281.0 | 3.91× faster |
| trace | 32 × 32 | 1,597.5 | 408.0 | 3.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| Arguments: clip aliases | 512 × 3, float64 | 4,040.1 | 1,030.0 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,701.0 | 4,000.0 | 3.93× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,069.2 | 272.0 | 3.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,600.5 | 3,200.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,001.0 | 3,300.0 | 3.94× faster |
| diff | 3 elements | 2,652.0 | 670.5 | 3.96× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,300.0 | 3,600.0 | 3.97× faster |
| full like | 1,024 elements | 1,355.0 | 341.0 | 3.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,000.0 | 1,500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 3,200.0 | 800.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| full | 1,024 elements | 1,149.0 | 287.0 | 4.00× faster |
| Array protocol: iter | 1,024 int64 elements | 42,804.6 | 10,682.2 | 4.01× faster |
| Array method: sum | 3 elements | 666.5 | 165.5 | 4.03× faster |
| broadcast shapes | 1,024 elements | 1,499.5 | 372.0 | 4.03× faster |
| 2D vector subtraction | existing row, tuple as left operand | 786.0 | 194.8 | 4.03× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,950.5 | 3,200.0 | 4.05× faster |
| flatnonzero | 3 elements | 1,523.0 | 376.0 | 4.05× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 35,700.0 | 8,800.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,400.0 | 4.07× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| ix  | 1,024 elements | 3,453.3 | 848.0 | 4.07× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,160.0 | 530.0 | 4.08× faster |
| moveaxis | 1 × 3 | 3,727.5 | 914.5 | 4.08× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 791.8 | 194.2 | 4.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.5 | 1,300.0 | 4.08× faster |
| Arguments: index range | 8 × 3, float64 | 2,865.1 | 700.0 | 4.09× faster |
| integer operator.matmul | 3 elements, int64 | 795.4 | 194.3 | 4.09× faster |
| sinh | 1,024 elements | 12,242.2 | 2,990.0 | 4.09× faster |
| 3D vector subtraction | existing row, tuple as left operand | 814.8 | 198.5 | 4.10× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,750.5 | 1,400.0 | 4.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,200.0 | 3,700.0 | 4.11× faster |
| Output reuse: copysign | 512 × 3, float64 | 2,185.0 | 530.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| Arguments: searchsorted right | 512 elements | 1,320.0 | 320.0 | 4.12× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,980.1 | 480.0 | 4.13× faster |
| broadcast arrays | 1,024 elements | 1,645.5 | 398.5 | 4.13× faster |
| cumsum | 1,024 elements | 4,585.1 | 1,110.0 | 4.13× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 820.3 | 198.4 | 4.13× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,045.0 | 1,220.0 | 4.14× faster |
| where | 3 elements | 929.9 | 224.6 | 4.14× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,148.5 | 277.3 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.5 | 700.0 | 4.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,350.0 | 3,700.0 | 4.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,950.5 | 3,600.0 | 4.15× faster |
| broadcast arrays | 3 elements | 1,645.0 | 396.0 | 4.15× faster |
| trace | 1 × 3 | 1,612.0 | 387.5 | 4.16× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,595.1 | 2,530.0 | 4.19× faster |
| Output reuse: clip | 8 × 3, float64 | 2,810.1 | 670.0 | 4.19× faster |
| repeat | 3 elements | 1,118.5 | 266.0 | 4.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,950.5 | 700.0 | 4.21× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 771.5 | 183.0 | 4.22× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,800.0 | 4.22× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,600.0 | 1,800.0 | 4.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,200.5 | 3,600.0 | 4.22× faster |
| moveaxis | 16 × 64 | 3,842.6 | 909.5 | 4.22× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 35,100.0 | 8,300.0 | 4.23× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,550.5 | 1,300.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D vector addition | existing row, tuple as left operand | 781.1 | 182.2 | 4.29× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,110.1 | 2,120.0 | 4.30× faster |
| full like | 3 elements | 1,003.5 | 233.5 | 4.30× faster |
| interp.unordered | 1,024 elements | 55,995.3 | 12,992.2 | 4.31× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,450.0 | 800.0 | 4.31× faster |
| identity | 2 × 2 | 1,950.5 | 451.5 | 4.32× faster |
| 2D vector addition | existing row, tuple as right operand | 780.0 | 180.5 | 4.32× faster |
| zeros like: dtype=bool | 8 elements | 1,210.0 | 280.0 | 4.32× faster |
| Output reuse: sum | 512 × 3, float64 | 10,340.1 | 2,390.0 | 4.33× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,540.2 | 2,430.1 | 4.34× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 810.1 | 186.6 | 4.34× faster |
| arctan2 | 1,024 elements | 15,455.3 | 3,551.6 | 4.35× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,090.0 | 250.0 | 4.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 809.8 | 185.3 | 4.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 3,500.0 | 800.0 | 4.38× faster |
| full | 3 elements | 807.5 | 184.5 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 1,300.0 | 4.38× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,420.0 | 780.0 | 4.38× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 830.9 | 189.5 | 4.38× faster |
| vecdot | 3 elements | 765.5 | 174.5 | 4.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 3,300.0 | 750.0 | 4.40× faster |
| ones | 1,024 elements | 1,289.6 | 292.9 | 4.40× faster |
| 3D vector addition | existing row, tuple as left operand | 817.2 | 185.6 | 4.40× faster |
| Output reuse: radians | 512 × 3, float64 | 2,730.0 | 620.0 | 4.40× faster |
| Arguments: var correction | 512 × 3, float64 | 29,360.4 | 6,665.1 | 4.41× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 802.7 | 182.0 | 4.41× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,680.0 | 830.0 | 4.43× faster |
| Array method: any | 1,024 elements | 1,820.5 | 409.5 | 4.45× faster |
| 2D vector subtraction | existing row, tuple as right operand | 817.4 | 183.5 | 4.45× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| broadcast shapes | 3 elements | 1,569.0 | 352.0 | 4.46× faster |
| 3D vector subtraction | existing row, tuple as right operand | 828.8 | 185.5 | 4.47× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,480.0 | 330.0 | 4.48× faster |
| amax | 1,024 elements | 1,974.3 | 439.6 | 4.49× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,950.5 | 1,100.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,150.5 | 700.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,150.5 | 700.0 | 4.50× faster |
| Arguments: std correction | 512 × 3, float64 | 30,425.4 | 6,750.1 | 4.51× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,560.1 | 1,010.0 | 4.51× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 750.0 | 4.53× faster |
| zeros like: dtype=float | 8 elements | 1,180.1 | 260.0 | 4.54× faster |
| fabs | 1,024 elements | 1,909.0 | 420.5 | 4.54× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,410.1 | 1,410.0 | 4.55× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,600.0 | 570.0 | 4.56× faster |
| around | 1,024 elements | 2,005.5 | 439.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| amin | 1,024 elements | 2,004.8 | 438.4 | 4.57× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,950.5 | 1,300.0 | 4.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 1,200.0 | 4.58× faster |
| all | 1,024 elements | 3,116.2 | 679.0 | 4.59× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,735.0 | 1,030.0 | 4.60× faster |
| identity | 32 × 32 | 2,537.5 | 551.0 | 4.61× faster |
| hstack | 1,024 elements | 2,875.1 | 624.1 | 4.61× faster |
| Arguments: searchsorted right | 8 elements | 1,290.0 | 280.0 | 4.61× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,300.4 | 6,355.1 | 4.61× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,525.0 | 330.0 | 4.62× faster |
| take | 3 elements | 1,252.5 | 271.0 | 4.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,700.0 | 800.0 | 4.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,700.0 | 800.0 | 4.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,700.0 | 800.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,250.5 | 700.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| radians | 1,024 elements | 1,800.8 | 385.8 | 4.67× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,860.1 | 825.0 | 4.68× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.5 | 1,000.0 | 4.70× faster |
| round | 1,024 elements | 1,898.0 | 403.3 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| deg2rad | 1,024 elements | 1,818.6 | 385.3 | 4.72× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,500.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 1,500.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,100.0 | 1,500.0 | 4.73× faster |
| Arguments: unique equal nan | 512 elements | 13,355.2 | 2,820.0 | 4.74× faster |
| unique: return counts | 512 elements | 15,080.2 | 3,180.1 | 4.74× faster |
| 2D vector cross product | pre-existing rows | 525.1 | 110.7 | 4.74× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,800.5 | 800.0 | 4.75× faster |
| unique: return index | 512 elements | 15,075.2 | 3,170.0 | 4.76× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,570.1 | 2,010.1 | 4.76× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,480.0 | 940.1 | 4.77× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 650.0 | 4.77× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,350.0 | 700.0 | 4.79× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,350.5 | 700.0 | 4.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,750.0 | 1,200.0 | 4.79× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,440.0 | 300.0 | 4.80× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,690.1 | 970.0 | 4.84× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 4,110.0 | 850.0 | 4.84× faster |
| zeros like: dtype=int | 8 elements | 1,260.0 | 260.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.5 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.5 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.5 | 700.0 | 4.86× faster |
| Output reuse: sinh | 512 × 3, float64 | 19,195.3 | 3,940.1 | 4.87× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,850.5 | 5,100.0 | 4.87× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,900.0 | 800.0 | 4.88× faster |
| array | 1,024 elements | 28,135.5 | 5,746.8 | 4.90× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,000.0 | 4.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,100.0 | 4.91× faster |
| ravel multi index | 1,024 elements | 4,871.1 | 992.0 | 4.91× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,450.0 | 700.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,755.0 | 760.0 | 4.94× faster |
| 3D vector addition | existing row, tuple as right operand | 900.9 | 181.7 | 4.96× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,895.4 | 6,010.1 | 4.97× faster |
| cross | 1,024 × 3 | 29,897.5 | 5,995.7 | 4.99× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,970.0 | 795.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 3,500.0 | 700.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 800.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 4,050.1 | 810.0 | 5.00× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,680.4 | 6,135.0 | 5.00× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,160.0 | 430.0 | 5.02× faster |
| broadcast to | 3 elements | 2,884.5 | 573.5 | 5.03× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,640.1 | 915.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.5 | 1,400.0 | 5.07× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 927.4 | 182.3 | 5.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,100.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,150.0 | 1,400.0 | 5.11× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,150.5 | 1,400.0 | 5.11× faster |
| expand dims | 3 elements | 2,257.5 | 440.5 | 5.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| broadcast to | 1,024 elements | 2,919.0 | 565.5 | 5.16× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| operator.matmul | 3 elements | 842.5 | 163.0 | 5.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,350.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 1,350.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 950.0 | 5.26× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.5 | 1,100.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,400.0 | 1,400.0 | 5.29× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,700.0 | 510.0 | 5.29× faster |
| Output reuse: std | 512 × 3, float64 | 34,545.5 | 6,525.1 | 5.29× faster |
| expand dims | 1,024 elements | 2,324.5 | 439.0 | 5.29× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,900.0 | 4,700.0 | 5.30× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,870.1 | 540.0 | 5.32× faster |
| inner | 3 elements | 839.5 | 157.5 | 5.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.5 | 600.0 | 5.33× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,605.4 | 5,735.1 | 5.34× faster |
| zeros like: dtype=int | 512 elements | 1,495.0 | 280.0 | 5.34× faster |
| determinant | 32 × 32 | 10,532.6 | 1,956.7 | 5.38× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 22,100.0 | 4,100.0 | 5.39× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,805.1 | 520.0 | 5.39× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,370.2 | 2,660.1 | 5.40× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,860.1 | 1,825.0 | 5.40× faster |
| ones like | 1,024 elements | 1,821.0 | 337.0 | 5.40× faster |
| linspace: dtype=int64 | 512 samples | 8,430.2 | 1,560.0 | 5.40× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,190.1 | 590.0 | 5.41× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,950.0 | 1,100.0 | 5.41× faster |
| zeros like: dtype=bool | 512 elements | 1,330.0 | 245.0 | 5.43× faster |
| indices | 32 × 32 | 4,086.6 | 752.5 | 5.43× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,320.0 | 610.0 | 5.44× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,275.1 | 600.0 | 5.46× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,860.0 | 890.0 | 5.46× faster |
| linalg.det | 32 × 32 | 10,513.6 | 1,921.0 | 5.47× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Output reuse: var | 512 × 3, float64 | 33,640.5 | 6,105.1 | 5.51× faster |
| meshgrid | two 32-element vectors | 17,545.7 | 3,180.0 | 5.52× faster |
| 2D vector dot product | pre-existing rows | 635.0 | 114.9 | 5.53× faster |
| zeros like: dtype=float | 512 elements | 1,500.0 | 270.0 | 5.56× faster |
| clip | 1,024 elements | 3,115.9 | 559.1 | 5.57× faster |
| Array method: all | 3 elements | 1,286.3 | 230.5 | 5.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,150.5 | 1,100.0 | 5.59× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 31,645.4 | 5,650.1 | 5.60× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,185.1 | 1,450.1 | 5.64× faster |
| 3D vector dot product | pre-existing rows | 647.3 | 114.6 | 5.65× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,650.5 | 1,000.0 | 5.65× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,380.1 | 1,480.1 | 5.66× faster |
| Array method: mean | 1,024 elements | 3,371.0 | 595.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,250.0 | 1,100.0 | 5.68× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,580.0 | 630.0 | 5.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,700.0 | 1,000.0 | 5.70× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,491.0 | 13,035.2 | 5.71× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,150.0 | 200.0 | 5.75× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,397.8 | 3,524.0 | 5.79× faster |
| outer | 3 elements | 2,167.5 | 373.5 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,100.0 | 5.82× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,690.1 | 1,320.0 | 5.83× faster |
| dot | 3 elements | 630.1 | 107.6 | 5.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,450.5 | 1,100.0 | 5.86× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 71,950.9 | 12,200.2 | 5.90× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 62,560.9 | 10,585.1 | 5.91× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,415.1 | 1,250.0 | 5.93× faster |
| argwhere | 1,024 elements | 6,284.3 | 1,053.8 | 5.96× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.5 | 500.0 | 6.00× faster |
| sum | 1,024 elements | 2,523.2 | 415.1 | 6.08× faster |
| Output reuse: mean | 512 × 3, float64 | 14,210.2 | 2,330.1 | 6.10× faster |
| random.uniform | 3 elements | 2,130.0 | 349.0 | 6.10× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 4,300.0 | 700.0 | 6.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,150.5 | 1,000.0 | 6.15× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,085.1 | 820.0 | 6.20× faster |
| ones | 3 elements | 925.3 | 148.4 | 6.24× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 4,400.0 | 700.5 | 6.28× faster |
| Array protocol: contains | 1,024 int64 elements | 2,328.5 | 366.5 | 6.35× faster |
| argmax | 3 elements | 1,438.0 | 225.5 | 6.38× faster |
| Output reuse: ptp | 512 × 3, float64 | 40,070.6 | 6,270.1 | 6.39× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,220.8 | 9,885.2 | 6.40× faster |
| argmin | 3 elements | 1,538.0 | 238.5 | 6.45× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,390.0 | 990.0 | 6.45× faster |
| ones like | 3 elements | 1,447.5 | 224.0 | 6.46× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,200.0 | 800.0 | 6.50× faster |
| meshgrid | two 3-element vectors | 15,702.2 | 2,397.0 | 6.55× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,510.0 | 230.0 | 6.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 3,300.0 | 500.0 | 6.60× faster |
| ptp | 3 elements | 2,479.5 | 375.5 | 6.60× faster |
| Array method: mean | 3 elements | 2,836.0 | 427.0 | 6.64× faster |
| 2D vector squared length | pre-existing rows | 700.0 | 105.1 | 6.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,000.0 | 600.0 | 6.67× faster |
| 3D vector squared length | pre-existing rows | 702.2 | 105.1 | 6.68× faster |
| Arguments: interp period | 8 elements | 10,740.2 | 1,590.0 | 6.75× faster |
| Output reuse: nansum | 512 × 3, float64 | 16,060.2 | 2,360.0 | 6.81× faster |
| linspace: dtype=float64 | 512 samples | 6,635.1 | 975.0 | 6.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 13,000.5 | 1,900.0 | 6.84× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 10,505.2 | 1,530.0 | 6.87× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,000.0 | 290.0 | 6.90× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,290.1 | 765.0 | 6.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,850.0 | 700.0 | 6.93× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,035.0 | 290.0 | 7.02× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,600.0 | 3,500.0 | 7.03× faster |
| argsort | 3 elements, non-monotonic | 1,585.5 | 225.0 | 7.05× faster |
| isneginf | 3 elements | 1,564.5 | 220.5 | 7.10× faster |
| linspace: dtype=bool | 512 samples | 7,590.1 | 1,060.0 | 7.16× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,450.0 | 340.0 | 7.21× faster |
| searchsorted | 3 elements | 1,218.5 | 169.0 | 7.21× faster |
| around | 3 elements | 1,608.0 | 223.0 | 7.21× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,835.0 | 390.0 | 7.27× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 8,300.1 | 1,140.0 | 7.28× faster |
| zeros like | 1,024 elements | 1,517.3 | 207.9 | 7.30× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,200.1 | 1,530.0 | 7.32× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,210.1 | 300.0 | 7.37× faster |
| squared length | 3 elements | 784.9 | 105.1 | 7.47× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 6,000.1 | 800.0 | 7.50× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,330.1 | 710.0 | 7.51× faster |
| hstack | 3 elements | 1,933.8 | 256.8 | 7.53× faster |
| Output reuse: prod | 512 × 3, float64 | 10,020.2 | 1,315.1 | 7.62× faster |
| Output reuse: amax | 512 × 3, float64 | 20,965.3 | 2,750.0 | 7.62× faster |
| zeros like | 3 elements | 1,166.1 | 152.6 | 7.64× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,750.1 | 880.0 | 7.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,600.0 | 1,900.0 | 7.68× faster |
| Output reuse: amin | 512 × 3, float64 | 21,120.3 | 2,745.1 | 7.69× faster |
| diagflat | 32 elements | 4,958.6 | 640.5 | 7.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| interp.periodic | 3 elements | 11,212.6 | 1,443.0 | 7.77× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,667.8 | 2,507.0 | 7.85× faster |
| Array protocol: repr | 1,024 int64 elements | 44,477.9 | 5,663.1 | 7.85× faster |
| linspace: array endpoints, axis=1 | 512 samples | 28,370.3 | 3,610.0 | 7.86× faster |
| linspace: endpoint=False | 512 samples | 5,435.1 | 690.0 | 7.88× faster |
| round | 3 elements | 1,349.0 | 170.7 | 7.90× faster |
| Output reuse: nanmin | 512 × 3, float64 | 22,455.3 | 2,840.1 | 7.91× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,010.0 | 250.0 | 8.04× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,570.1 | 440.1 | 8.11× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,880.0 | 230.0 | 8.17× faster |
| prod | 3 elements | 1,769.0 | 215.0 | 8.23× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,895.0 | 230.0 | 8.24× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 6,600.0 | 800.0 | 8.25× faster |
| linspace | 1,024 elements | 6,480.6 | 783.1 | 8.28× faster |
| linspace: dtype=int64 | 8 samples | 6,820.1 | 820.0 | 8.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 5,000.5 | 600.0 | 8.33× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,345.0 | 280.0 | 8.38× faster |
| Output reuse: nanmax | 512 × 3, float64 | 22,425.3 | 2,665.1 | 8.41× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,925.1 | 820.0 | 8.45× faster |
| linspace: retstep=True | 512 samples | 6,095.1 | 720.0 | 8.47× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 400.5 | 8.49× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,600.5 | 1,600.0 | 8.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,700.0 | 1,600.0 | 8.56× faster |
| Output reuse: amin | 8 × 3, float64 | 2,750.0 | 320.0 | 8.59× faster |
| indices | 2 × 2 | 2,907.0 | 336.0 | 8.65× faster |
| Output reuse: amax | 8 × 3, float64 | 2,770.0 | 320.0 | 8.66× faster |
| cumsum | 3 elements | 2,030.5 | 233.5 | 8.70× faster |
| diagflat | 3 elements | 4,635.6 | 530.0 | 8.75× faster |
| Output reuse: prod | 8 × 3, float64 | 2,550.1 | 290.0 | 8.79× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,615.1 | 750.0 | 8.82× faster |
| isposinf | 3 elements | 1,999.0 | 226.5 | 8.83× faster |
| Output reuse: sum | 8 × 3, float64 | 2,740.0 | 310.0 | 8.84× faster |
| Arguments: unique options | 512 elements | 34,530.4 | 3,895.1 | 8.87× faster |
| std | 1,024 elements | 13,946.2 | 1,563.0 | 8.92× faster |
| unique: return index | 8 elements | 5,810.1 | 640.0 | 9.08× faster |
| Output reuse: all | 8 × 3, float64 | 2,650.0 | 290.0 | 9.14× faster |
| 3D vector squared distance | pre-existing rows | 1,162.0 | 126.4 | 9.19× faster |
| Output reuse: any | 8 × 3, float64 | 2,700.0 | 290.0 | 9.31× faster |
| isclose | 1,024 elements | 22,078.3 | 2,332.5 | 9.47× faster |
| tile | 1,024 elements | 4,494.1 | 474.5 | 9.47× faster |
| clip | 3 elements | 2,444.3 | 255.1 | 9.58× faster |
| 2D vector squared distance | pre-existing rows | 1,176.0 | 122.0 | 9.64× faster |
| mean | 1,024 elements | 3,853.1 | 399.5 | 9.64× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 31,350.5 | 3,250.5 | 9.64× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,840.5 | 3,555.1 | 9.80× faster |
| any | 3 elements | 2,424.0 | 246.5 | 9.83× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,725.9 | 6,235.1 | 9.90× faster |
| Output reuse: nanmax | 8 × 3, float64 | 4,100.1 | 410.0 | 10.00× faster |
| cumprod | 3 elements | 1,883.9 | 188.1 | 10.02× faster |
| linspace: dtype=float64 | 8 samples | 5,815.1 | 580.0 | 10.03× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 62,380.8 | 6,110.1 | 10.21× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,990.1 | 390.0 | 10.23× faster |
| unique with inverse indices | 512 elements, int64, reversed | 32,750.0 | 3,200.0 | 10.23× faster |
| amax | 3 elements | 1,672.4 | 163.3 | 10.24× faster |
| squared distance | 3 elements | 1,216.9 | 118.8 | 10.24× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 10,220.1 | 990.0 | 10.32× faster |
| determinant | 3 × 3 | 3,147.0 | 303.8 | 10.36× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,800.1 | 270.0 | 10.37× faster |
| amin | 3 elements | 1,707.1 | 164.2 | 10.40× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,610.0 | 250.0 | 10.44× faster |
| linalg.det | 3 × 3 | 3,198.4 | 305.9 | 10.46× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,530.9 | 6,150.1 | 10.49× faster |
| nansum | 1,024 elements, finite/NaN | 8,620.6 | 818.5 | 10.53× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,800.0 | 1,400.0 | 10.57× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,030.0 | 190.1 | 10.68× faster |
| linspace: dtype=bool | 8 samples | 6,625.1 | 620.0 | 10.69× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 62,000.8 | 5,795.0 | 10.70× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 70,095.9 | 6,515.0 | 10.76× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,410.8 | 5,790.1 | 10.78× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 69,540.9 | 6,435.1 | 10.81× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 67,940.9 | 6,240.1 | 10.89× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 3,050.0 | 280.0 | 10.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,300.0 | 1,300.0 | 11.00× faster |
| 3D vector length (norm) | pre-existing rows | 1,602.1 | 145.6 | 11.00× faster |
| sum | 3 elements | 2,202.2 | 194.5 | 11.32× faster |
| linspace: retstep=True | 8 samples | 5,470.1 | 480.0 | 11.40× faster |
| 2D vector length (norm) | pre-existing rows | 1,598.4 | 139.6 | 11.45× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,900.5 | 2,300.0 | 11.70× faster |
| any | 1,024 elements | 2,829.5 | 241.0 | 11.74× faster |
| Output reuse: any | 512 × 3, float64 | 9,050.1 | 770.0 | 11.75× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 30,330.4 | 2,580.0 | 11.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,200.5 | 1,200.0 | 11.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,250.5 | 1,200.0 | 11.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,301.0 | 1,200.0 | 11.92× faster |
| vector norm: ord=3, axis=0 | 8 elements | 5,380.1 | 450.0 | 11.96× faster |
| linspace: endpoint=False | 8 samples | 5,150.1 | 430.0 | 11.98× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,450.5 | 1,200.0 | 12.04× faster |
| Output reuse: all | 512 × 3, float64 | 9,825.1 | 810.0 | 12.13× faster |
| linalg.norm | 3 elements | 1,770.1 | 145.4 | 12.17× faster |
| unique with inverse indices | 512 elements, float64, reversed | 31,850.5 | 2,600.0 | 12.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,150.0 | 1,150.0 | 12.30× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 8,775.2 | 710.0 | 12.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 31,445.5 | 2,540.1 | 12.38× faster |
| 3D vector distance | pre-existing rows | 2,183.6 | 172.9 | 12.63× faster |
| allclose | 1,024 elements | 25,145.8 | 1,986.0 | 12.66× faster |
| distance | 3 elements | 2,132.4 | 168.2 | 12.68× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 5,420.1 | 425.0 | 12.75× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,585.0 | 280.0 | 12.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,650.5 | 1,200.0 | 13.04× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 33,020.5 | 2,510.0 | 13.16× faster |
| 2D vector distance | pre-existing rows | 2,187.6 | 165.1 | 13.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,750.0 | 1,100.0 | 13.41× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,940.1 | 290.0 | 13.59× faster |
| mean | 3 elements | 3,449.0 | 253.5 | 13.61× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,000.5 | 1,100.0 | 13.64× faster |
| unravel index | 1,024 elements | 14,896.7 | 1,077.5 | 13.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,700.0 | 1,100.0 | 14.27× faster |
| nansum | 3 elements, finite/NaN | 5,070.6 | 343.5 | 14.76× faster |
| all | 3 elements | 2,562.2 | 173.2 | 14.79× faster |
| 2D vector normalization | pre-existing rows | 2,445.0 | 164.2 | 14.89× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,730.1 | 250.0 | 14.92× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,500.1 | 300.0 | 15.00× faster |
| 3D vector normalization | pre-existing rows | 2,470.7 | 164.6 | 15.01× faster |
| normalize | 3 elements | 2,343.9 | 153.7 | 15.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 22,100.3 | 1,430.0 | 15.45× faster |
| roll | 1,024 elements | 9,903.6 | 640.0 | 15.47× faster |
| tile | 3 elements | 4,047.1 | 258.5 | 15.66× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,100.0 | 900.0 | 15.67× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 344,754.6 | 21,985.3 | 15.68× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,200.0 | 900.0 | 15.78× faster |
| argwhere | 3 elements | 2,953.1 | 184.8 | 15.98× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,900.5 | 900.0 | 16.56× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,100.0 | 900.0 | 16.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,750.5 | 800.0 | 17.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,800.5 | 800.0 | 17.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,500.0 | 800.0 | 18.12× faster |
| nanmin | 3 elements, finite/NaN | 3,475.0 | 188.5 | 18.44× faster |
| roll | 3 elements | 9,247.6 | 500.5 | 18.48× faster |
| Array protocol: contains | 3 int64 elements | 1,885.5 | 101.3 | 18.61× faster |
| nanmax | 3 elements, finite/NaN | 3,580.0 | 192.0 | 18.65× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,000.0 | 800.0 | 18.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,300.5 | 700.0 | 19.00× faster |
| Output reuse: var | 8 × 3, float64 | 12,705.1 | 660.0 | 19.25× faster |
| Output reuse: mean | 8 × 3, float64 | 5,990.1 | 310.0 | 19.32× faster |
| linspace | 3 elements | 6,131.0 | 316.5 | 19.37× faster |
| random.randint | 3 elements | 6,610.6 | 338.5 | 19.53× faster |
| Output reuse: std | 8 × 3, float64 | 13,095.1 | 670.0 | 19.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,100.0 | 600.0 | 20.17× faster |
| Arguments: unique equal nan | 8 elements | 10,490.2 | 510.0 | 20.57× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,700.0 | 600.0 | 21.17× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,870.1 | 320.0 | 21.47× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,770.1 | 545.0 | 21.60× faster |
| unique: axis=0, return index | 512 × 2 | 279,473.8 | 12,835.2 | 21.77× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,101.0 | 600.0 | 21.84× faster |
| unique: return counts | 8 elements | 11,740.1 | 535.0 | 21.94× faster |
| mean function: out | 512 × 4 × 3, float64 | 66,810.8 | 2,980.0 | 22.42× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,595.8 | 2,700.0 | 22.44× faster |
| Arguments: var correction | 8 × 3, float64 | 11,340.1 | 505.1 | 22.45× faster |
| linspace: array endpoints, axis=1 | 8 samples | 19,815.3 | 870.0 | 22.78× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,995.1 | 480.0 | 22.91× faster |
| Arguments: std correction | 8 × 3, float64 | 11,705.2 | 510.0 | 22.95× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,425.1 | 495.0 | 23.08× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 271,508.7 | 11,670.1 | 23.27× faster |
| unique | 3 elements | 10,400.0 | 446.8 | 23.28× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 16,300.0 | 700.0 | 23.29× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,350.1 | 520.0 | 23.75× faster |
| unique: axis=0, return counts | 512 × 2 | 264,793.5 | 10,800.1 | 24.52× faster |
| unique with inverse indices | 8 elements, int64, reversed | 16,450.0 | 650.0 | 25.31× faster |
| unique with inverse indices | 8 elements, float64, reversed | 18,150.5 | 700.0 | 25.93× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 66,715.9 | 2,530.0 | 26.37× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 74,066.0 | 2,800.0 | 26.45× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,475.8 | 2,165.0 | 27.47× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,550.0 | 600.0 | 27.58× faster |
| Arguments: unique options | 8 elements | 22,215.3 | 800.0 | 27.77× faster |
| sum method: out | 512 × 4 × 3, float64 | 60,425.8 | 2,170.0 | 27.85× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,865.8 | 2,090.0 | 28.17× faster |
| unique: return index, return counts, return inverse | 8 elements | 22,290.3 | 790.0 | 28.22× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,970.8 | 1,880.0 | 31.37× faster |
| isclose | 3 elements | 17,703.2 | 540.5 | 32.75× faster |
| std | 3 elements | 12,112.7 | 341.0 | 35.52× faster |
| allclose | 3 elements | 20,311.3 | 346.0 | 58.70× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 58,510.8 | 990.0 | 59.10× faster |
| unique: axis=0, return index | 8 × 2 | 45,460.6 | 720.0 | 63.14× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 64,650.9 | 900.0 | 71.83× faster |
| unique: axis=0, return counts | 8 × 2 | 63,530.8 | 860.0 | 73.87× faster |
| 3D vector cross product | pre-existing rows | 21,319.8 | 161.2 | 132.26× faster |
| cross | 3 elements | 21,498.9 | 159.1 | 135.13× faster |
| Array protocol: repr | 3 int64 elements | 30,952.4 | 168.5 | 183.69× faster |
| coplanar | 4 points | 30,081.4 | 76.0 | 395.81× faster |
| coplanar | 1,024 points | 1,399,890.9 | 1,742.0 | 803.61× faster |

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

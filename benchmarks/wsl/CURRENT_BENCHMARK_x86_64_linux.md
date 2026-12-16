# nvarray full benchmark (x86_64, linux)

**2026-12-15 17:37 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1948/1997**
Median nvarray vs NumPy: **2.60× faster** · Average nvarray vs NumPy: **4.97× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 10,690.1 | 16,675.2 | 1.56× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,730.2 | 19,080.3 | 1.50× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,680.2 | 21,300.3 | 1.45× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 710.8 | 901.3 | 1.27× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,100.0 | 18,900.0 | 1.25× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,100.5 | 21,401.0 | 1.25× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,904.1 | 8,491.1 | 1.23× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,000.0 | 18,400.0 | 1.23× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 721.4 | 881.7 | 1.22× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 722.4 | 879.9 | 1.22× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 724.1 | 881.7 | 1.22× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 4,300.0 | 5,200.0 | 1.21× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,100.0 | 18,000.0 | 1.19× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,800.0 | 21,200.5 | 1.19× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,600.0 | 20,800.0 | 1.18× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,300.0 | 2,700.0 | 1.17× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,601.0 | 18,300.0 | 1.17× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,900.0 | 18,600.0 | 1.17× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,000.0 | 21,000.0 | 1.17× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 846.6 | 987.6 | 1.17× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 978.0 | 1,135.2 | 1.16× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 813.5 | 940.4 | 1.16× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 21,900.0 | 25,200.0 | 1.15× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 22,300.0 | 25,500.0 | 1.14× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 771.9 | 876.4 | 1.14× slower |
| right shift **NumPy wins** | 1,024 elements | 902.3 | 1,024.4 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,400.0 | 18,601.0 | 1.13× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,400.5 | 18,600.5 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,500.0 | 18,700.0 | 1.13× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 778.1 | 880.4 | 1.13× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 23,600.0 | 26,200.0 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 23,500.0 | 25,900.5 | 1.10× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,560.0 | 1,700.0 | 1.09× slower |
| vecdot **NumPy wins** | 1,024 elements | 970.5 | 1,048.0 | 1.08× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 82.4 | 88.5 | 1.07× slower |
| divide **NumPy wins** | 1,024 elements | 978.5 | 1,018.5 | 1.04× slower |
| true divide **NumPy wins** | 1,024 elements | 970.3 | 1,006.3 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 120.5 | 124.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 121.0 | 124.0 | 1.02× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 21,745.3 | 22,245.3 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 121.0 | 123.5 | 1.02× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 19,000.2 | 19,355.2 | 1.02× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 610.0 | 620.0 | 1.02× slower |
| Output reuse: log1p **NumPy wins** | 8 × 3, float64 | 650.0 | 660.1 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 122.0 | 123.5 | 1.01× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 23,800.0 | 24,000.5 | 1.01× slower |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 2,000.0 | 2,000.0 | same speed |
| Output reuse: log2 | 8 × 3, float64 | 620.0 | 620.0 | same speed |
| Output reuse: expm1 | 8 × 3, float64 | 620.0 | 620.0 | same speed |
| bincount | 1,024 elements | 1,455.5 | 1,451.5 | 1.00× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 125,186.7 | 124,491.1 | 1.01× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,650.0 | 2,630.0 | 1.01× faster |
| integer not equal | 1,024 elements, int64 | 696.0 | 682.8 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 139,349.8 | 136,473.8 | 1.02× faster |
| Output reuse: arctan | 8 × 3, float64 | 630.0 | 615.0 | 1.02× faster |
| integer equal | 1,024 elements, int64 | 666.7 | 650.5 | 1.02× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 3,700.0 | 1.03× faster |
| Output reuse: exp | 8 × 3, float64 | 620.0 | 600.0 | 1.03× faster |
| left shift | 1,024 elements | 789.5 | 758.2 | 1.04× faster |
| Array method: tolist | 1,024 elements | 25,562.3 | 24,509.3 | 1.04× faster |
| random.uniform | 1,024 elements | 9,125.6 | 8,746.6 | 1.04× faster |
| Output reuse: arcsin | 8 × 3, float64 | 650.0 | 620.0 | 1.05× faster |
| Array method: tolist | 3 elements | 212.4 | 201.7 | 1.05× faster |
| operator.left shift | 1,024 elements | 871.4 | 826.7 | 1.05× faster |
| isfinite | 1,024 elements | 726.5 | 687.5 | 1.06× faster |
| divmod | 1,024 elements | 9,507.9 | 8,942.3 | 1.06× faster |
| pow | 1,024 elements | 14,650.2 | 13,717.7 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 270.4 | 253.0 | 1.07× faster |
| Array protocol: len | 1,024 int64 elements | 91.1 | 83.9 | 1.09× faster |
| power | 1,024 elements | 14,896.7 | 13,605.2 | 1.09× faster |
| Output reuse: isinf | 512 × 3, float64 | 800.0 | 730.0 | 1.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,200.0 | 2,900.0 | 1.10× faster |
| logical not | 1,024 elements | 1,138.9 | 1,030.0 | 1.11× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,567.8 | 18,568.2 | 1.11× faster |
| integer operator.equal | 1,024 elements, int64 | 715.4 | 643.1 | 1.11× faster |
| Output reuse: log10 | 8 × 3, float64 | 690.0 | 620.0 | 1.11× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,410.3 | 20,060.3 | 1.12× faster |
| pow | 3 elements | 449.3 | 401.0 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 358.5 | 319.0 | 1.12× faster |
| integer maximum | 1,024 elements, int64 | 763.1 | 678.7 | 1.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Output reuse: square | 8 × 3, float64 | 440.0 | 390.0 | 1.13× faster |
| Output reuse: degrees | 8 × 3, float64 | 520.0 | 460.0 | 1.13× faster |
| Output reuse: floor divide | 8 × 3, float64 | 830.0 | 730.0 | 1.14× faster |
| Array method: transpose | 3 elements | 307.0 | 270.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,477.9 | 2,178.0 | 1.14× faster |
| power | 3 elements | 458.9 | 403.3 | 1.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,900.0 | 1.14× faster |
| Array method: tobytes | 3 elements | 157.9 | 138.7 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 200.0 | 175.0 | 1.14× faster |
| integer operator.not equal | 1,024 elements, int64 | 765.7 | 669.5 | 1.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,300.0 | 12,500.5 | 1.14× faster |
| mod | 3 elements | 504.5 | 439.2 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 479.4 | 416.9 | 1.15× faster |
| integer minimum | 1,024 elements, int64 | 780.3 | 676.7 | 1.15× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,620.1 | 1,405.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 314.5 | 272.0 | 1.16× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 120,444.1 | 104,044.9 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 220.0 | 190.0 | 1.16× faster |
| Arguments: asarray copy | 512 × 3, float64 | 220.0 | 190.0 | 1.16× faster |
| random.seed | seed value | 1,747.5 | 1,507.5 | 1.16× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 570.0 | 490.0 | 1.16× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 21,156.8 | 18,128.7 | 1.17× faster |
| Output reuse: isnan | 512 × 3, float64 | 760.0 | 650.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 98,403.3 | 83,347.6 | 1.18× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,400.1 | 1,175.1 | 1.19× faster |
| Output reuse: less | 512 × 3, float64 | 1,010.0 | 845.0 | 1.20× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,030.0 | 860.1 | 1.20× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 15,000.0 | 12,500.0 | 1.20× faster |
| mod | 1,024 elements | 8,515.2 | 7,094.5 | 1.20× faster |
| fmin.different | 1,024 elements | 939.0 | 778.5 | 1.21× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,040.0 | 860.0 | 1.21× faster |
| Output reuse: equal | 512 × 3, float64 | 1,030.0 | 850.0 | 1.21× faster |
| Output reuse: greater | 512 × 3, float64 | 1,040.1 | 850.0 | 1.22× faster |
| signbit | 3 elements | 399.0 | 325.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 264.0 | 214.1 | 1.23× faster |
| fmin | 1,024 elements | 1,051.5 | 852.0 | 1.23× faster |
| floor divide | 1,024 elements | 8,760.3 | 7,097.3 | 1.23× faster |
| subtract | 1,024 elements | 712.7 | 577.3 | 1.23× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 785.0 | 1.24× faster |
| Arguments: astype copy | 512 × 3, float64 | 235.0 | 190.0 | 1.24× faster |
| remainder | 3 elements | 431.0 | 348.1 | 1.24× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,200.0 | 1.25× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,050.0 | 835.1 | 1.26× faster |
| Output reuse: sinh | 8 × 3, float64 | 770.0 | 610.0 | 1.26× faster |
| Arguments: array copy | 8 × 3, float64 | 215.0 | 170.0 | 1.26× faster |
| not equal | 1,024 elements | 632.3 | 499.1 | 1.27× faster |
| Output reuse: remainder | 8 × 3, float64 | 800.0 | 630.0 | 1.27× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 940.0 | 740.0 | 1.27× faster |
| remainder | 1,024 elements | 8,184.4 | 6,434.9 | 1.27× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,890.1 | 3,835.0 | 1.28× faster |
| isinf | 1,024 elements | 675.5 | 529.5 | 1.28× faster |
| trunc | 3 elements | 486.5 | 380.0 | 1.28× faster |
| Output reuse: trunc | 512 × 3, float64 | 910.0 | 710.0 | 1.28× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 257.0 | 200.5 | 1.28× faster |
| interp | 1,024 elements | 6,936.6 | 5,404.1 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 2,862.3 | 2,225.9 | 1.29× faster |
| fmax | 1,024 elements | 1,099.5 | 848.5 | 1.30× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,640.1 | 1,260.1 | 1.30× faster |
| Output reuse: power | 8 × 3, float64 | 990.0 | 760.0 | 1.30× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,245.1 | 4,020.1 | 1.30× faster |
| Output reuse: trunc | 8 × 3, float64 | 510.0 | 390.0 | 1.31× faster |
| less equal | 1,024 elements | 612.0 | 464.5 | 1.32× faster |
| Output reuse: sign | 512 × 3, float64 | 1,700.1 | 1,290.0 | 1.32× faster |
| logical and | 1,024 elements | 1,644.4 | 1,247.0 | 1.32× faster |
| Output reuse: cos | 8 × 3, float64 | 620.0 | 470.0 | 1.32× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,325.1 | 4,780.1 | 1.32× faster |
| Array method: ravel | 1,024 elements | 187.8 | 141.7 | 1.33× faster |
| trunc | 1,024 elements | 830.5 | 624.0 | 1.33× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 600.0 | 450.0 | 1.33× faster |
| less | 1,024 elements | 626.7 | 468.9 | 1.34× faster |
| Output reuse: square | 512 × 3, float64 | 870.0 | 650.0 | 1.34× faster |
| Array method: ravel | 3 elements | 187.7 | 139.8 | 1.34× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,485.1 | 3,325.0 | 1.35× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,770.1 | 1,310.0 | 1.35× faster |
| fromiter | 1,024 elements | 23,118.3 | 17,098.7 | 1.35× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,450.0 | 1,070.0 | 1.36× faster |
| logical xor | 1,024 elements | 1,796.6 | 1,325.6 | 1.36× faster |
| floor divide | 3 elements | 438.0 | 322.2 | 1.36× faster |
| equal | 1,024 elements | 636.1 | 467.1 | 1.36× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 300.0 | 1.37× faster |
| greater | 1,024 elements | 647.2 | 472.3 | 1.37× faster |
| Output reuse: arccos | 8 × 3, float64 | 650.0 | 470.0 | 1.38× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,710.1 | 1,230.0 | 1.39× faster |
| Output reuse: sin | 8 × 3, float64 | 640.0 | 460.0 | 1.39× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,730.1 | 9,840.1 | 1.40× faster |
| Arguments: bincount weights | 512 elements | 1,190.0 | 850.0 | 1.40× faster |
| empty | 1,024 elements | 233.7 | 166.8 | 1.40× faster |
| Array method: reshape | 3 elements | 260.9 | 186.2 | 1.40× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,815.2 | 9,830.1 | 1.41× faster |
| greater equal | 1,024 elements | 647.5 | 460.4 | 1.41× faster |
| square | 3 elements | 473.5 | 336.5 | 1.41× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 2,700.0 | 1.41× faster |
| squeeze | 1 × 3 | 391.0 | 277.5 | 1.41× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,700.0 | 3,300.0 | 1.42× faster |
| Output reuse: signbit | 512 × 3, float64 | 770.0 | 540.0 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: astype copy | 8 × 3, float64 | 230.0 | 160.1 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 2,500.0 | 1.44× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,110.0 | 770.0 | 1.44× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,700.0 | 1.44× faster |
| Arguments: empty like shape | 512 × 3, float64 | 520.0 | 360.0 | 1.44× faster |
| Output reuse: tan | 8 × 3, float64 | 680.0 | 470.0 | 1.45× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,450.5 | 1,000.0 | 1.45× faster |
| sqrt | 1,024 elements | 1,142.4 | 786.5 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,100.0 | 1.45× faster |
| empty | 3 elements | 208.8 | 143.1 | 1.46× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,300.0 | 1.46× faster |
| flip | 3 elements | 605.5 | 414.0 | 1.46× faster |
| isnan | 1,024 elements | 643.0 | 436.5 | 1.47× faster |
| float64 | scalar 3 | 221.0 | 150.0 | 1.47× faster |
| Output reuse: rint | 512 × 3, float64 | 855.1 | 580.1 | 1.47× faster |
| Output reuse: ceil | 512 × 3, float64 | 870.0 | 590.0 | 1.47× faster |
| Output reuse: isfinite | 512 × 3, float64 | 790.1 | 535.0 | 1.48× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,150.0 | 1.48× faster |
| float64 | scalar 1,024 | 221.0 | 149.5 | 1.48× faster |
| Arguments: fromiter count | 512 Python integers | 11,355.2 | 7,675.1 | 1.48× faster |
| signbit | 1,024 elements | 613.5 | 411.5 | 1.49× faster |
| Output reuse: floor | 512 × 3, float64 | 850.1 | 570.0 | 1.49× faster |
| concatenate | 3 elements | 679.5 | 455.5 | 1.49× faster |
| Array method: astype | 1,024 elements | 947.9 | 634.2 | 1.49× faster |
| add | 1,024 elements | 781.4 | 522.8 | 1.49× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,615.0 | 1,080.0 | 1.50× faster |
| nvarray | 3 elements | 221.8 | 148.3 | 1.50× faster |
| maximum | 1,024 elements | 930.6 | 621.4 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| Output reuse: logical not | 8 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| unique | 1,024 elements | 12,240.2 | 8,137.1 | 1.50× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,450.1 | 960.0 | 1.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,100.0 | 4,700.0 | 1.51× faster |
| zeros | 3 elements | 221.9 | 146.2 | 1.52× faster |
| sign | 1,024 elements | 1,246.7 | 820.5 | 1.52× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 14,500.0 | 9,500.0 | 1.53× faster |
| Array method: flatten | 3 elements | 290.6 | 189.9 | 1.53× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,680.0 | 1,750.0 | 1.53× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,950.1 | 3,230.1 | 1.53× faster |
| subtract | 3 elements | 407.3 | 265.7 | 1.53× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,300.0 | 2,800.0 | 1.54× faster |
| integer multiply | 1,024 elements, int64 | 812.2 | 528.5 | 1.54× faster |
| frombuffer.writable | 1,024 elements | 440.5 | 286.0 | 1.54× faster |
| iterable | 3 elements | 201.0 | 130.5 | 1.54× faster |
| Output reuse: divide | 512 × 3, float64 | 1,680.0 | 1,090.0 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| Array method: prod | 1,024 elements | 1,972.5 | 1,275.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,800.0 | 3,100.0 | 1.55× faster |
| zeros | 1,024 elements | 353.9 | 227.6 | 1.55× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,800.0 | 1,800.0 | 1.56× faster |
| flip | 1,024 elements | 647.0 | 415.5 | 1.56× faster |
| square | 1,024 elements | 732.0 | 470.0 | 1.56× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 75,361.0 | 48,380.6 | 1.56× faster |
| integer operator.multiply | 1,024 elements, int64 | 846.9 | 540.7 | 1.57× faster |
| where(condition): 1d | 8 elements | 470.0 | 300.0 | 1.57× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,090.1 | 2,610.1 | 1.57× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,270.0 | 810.0 | 1.57× faster |
| hypot | 1,024 elements | 9,733.8 | 6,198.6 | 1.57× faster |
| add | 3 elements | 412.8 | 262.3 | 1.57× faster |
| Output reuse: invert | 512 × 3, int64 | 850.0 | 540.0 | 1.57× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,100.0 | 2,600.0 | 1.58× faster |
| atleast 1d | 3 elements | 344.5 | 218.0 | 1.58× faster |
| sqrt out | 512 elements | 950.1 | 600.0 | 1.58× faster |
| multiply | 1,024 elements | 944.7 | 596.4 | 1.58× faster |
| Arguments: transpose axes | 8 × 3, float64 | 650.0 | 410.1 | 1.58× faster |
| multiply | 3 elements | 445.5 | 280.3 | 1.59× faster |
| concatenate | 1,024 elements | 1,184.5 | 745.0 | 1.59× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,765.0 | 1,110.0 | 1.59× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 74,336.0 | 46,735.7 | 1.59× faster |
| atleast 1d | 1,024 elements | 346.0 | 217.5 | 1.59× faster |
| iterable | 1,024 elements | 207.0 | 130.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 3,000.0 | 1.60× faster |
| Output reuse: radians | 8 × 3, float64 | 520.0 | 325.0 | 1.60× faster |
| Output reuse: add | 512 × 3, float64 | 1,130.0 | 705.0 | 1.60× faster |
| copysign | 3 elements | 475.5 | 296.0 | 1.61× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,150.0 | 3,200.0 | 1.61× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 900.0 | 1.61× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.5 | 900.0 | 1.61× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,580.0 | 980.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,700.0 | 6,000.0 | 1.62× faster |
| Array method: copy | 3 elements | 304.1 | 187.8 | 1.62× faster |
| minimum | 1,024 elements | 915.2 | 565.0 | 1.62× faster |
| rad2deg | 3 elements | 372.8 | 229.6 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| floor | 1,024 elements | 669.8 | 412.1 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 720.8 | 443.3 | 1.63× faster |
| array | 3 elements | 372.9 | 228.8 | 1.63× faster |
| ceil | 1,024 elements | 684.1 | 416.7 | 1.64× faster |
| log | 1,024 elements | 5,406.6 | 3,285.0 | 1.65× faster |
| nvarray | 1,024 elements | 331.4 | 201.3 | 1.65× faster |
| radians | 3 elements | 373.3 | 226.7 | 1.65× faster |
| Output reuse: hypot | 512 × 3, float64 | 13,100.2 | 7,950.1 | 1.65× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,220.0 | 740.0 | 1.65× faster |
| true divide | 3 elements | 400.4 | 242.8 | 1.65× faster |
| degrees | 3 elements | 372.4 | 225.6 | 1.65× faster |
| Output reuse: negative | 512 × 3, float64 | 860.0 | 520.0 | 1.65× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,340.0 | 810.0 | 1.65× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,125.0 | 680.0 | 1.65× faster |
| sin out | 8 elements | 480.1 | 290.0 | 1.66× faster |
| expm1 | 1,024 elements | 6,677.1 | 4,032.6 | 1.66× faster |
| Arguments: empty like shape | 8 × 3, float64 | 530.0 | 320.0 | 1.66× faster |
| Output reuse: abs | 512 × 3, float64 | 880.0 | 530.0 | 1.66× faster |
| deg2rad | 3 elements | 374.2 | 225.3 | 1.66× faster |
| divide | 3 elements | 400.1 | 240.7 | 1.66× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,330.0 | 800.0 | 1.66× faster |
| bitwise and | 1,024 elements | 772.0 | 463.3 | 1.67× faster |
| Array method: max | 1,024 elements | 872.4 | 523.5 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,220.0 | 730.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 3,050.5 | 1.67× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 770.0 | 460.0 | 1.67× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,650.1 | 1,580.1 | 1.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.0 | 6,900.0 | 1.68× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 66,865.8 | 39,640.5 | 1.69× faster |
| Arguments: take clip | 512 × 3, float64 | 3,080.0 | 1,825.1 | 1.69× faster |
| frombuffer.writable | 3 elements | 316.0 | 187.0 | 1.69× faster |
| Output reuse: isfinite | 8 × 3, float64 | 440.0 | 260.0 | 1.69× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,980.0 | 1,760.0 | 1.69× faster |
| var | 1,024 elements | 13,776.7 | 8,134.1 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,100.0 | 3,600.0 | 1.69× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.5 | 2,300.0 | 1.70× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 951.4 | 561.0 | 1.70× faster |
| Arguments: round decimals | 512 × 3, float64 | 5,050.1 | 2,975.1 | 1.70× faster |
| linalg.norm | 1,024 elements | 1,667.8 | 981.6 | 1.70× faster |
| Output reuse: stack | 512 × 3, float64 | 8,090.2 | 4,760.1 | 1.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 2,000.0 | 1.70× faster |
| around.decimals | 1,024 elements | 4,656.6 | 2,723.0 | 1.71× faster |
| Output reuse: divide | 8 × 3, float64 | 650.0 | 380.0 | 1.71× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 770.0 | 450.0 | 1.71× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,130.0 | 660.0 | 1.71× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 700.5 | 1.71× faster |
| fabs | 3 elements | 392.5 | 229.0 | 1.71× faster |
| Array protocol: unpickle | 1,024 int64 elements | 7,192.3 | 4,195.5 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,500.0 | 6,700.0 | 1.72× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,660.4 | 18,425.2 | 1.72× faster |
| integer operator.subtract | 1,024 elements, int64 | 768.0 | 446.1 | 1.72× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.0 | 900.0 | 1.72× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 900.0 | 1.72× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,800.0 | 2,200.0 | 1.73× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 795.0 | 460.0 | 1.73× faster |
| Output reuse: isinf | 8 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| Arguments: fromiter count | 8 Python integers | 900.1 | 520.0 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,850.5 | 2,800.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,200.0 | 3,000.0 | 1.73× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 750.0 | 1.73× faster |
| integer add | 1,024 elements, int64 | 722.6 | 416.5 | 1.73× faster |
| round.decimals | 1,024 elements | 5,142.6 | 2,961.5 | 1.74× faster |
| Arguments: transpose axes | 512 × 3, float64 | 730.0 | 420.0 | 1.74× faster |
| atleast 2d | 3 elements | 581.5 | 334.5 | 1.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 2,300.0 | 1.74× faster |
| Array method: min | 1,024 elements | 894.9 | 514.4 | 1.74× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 395.8 | 227.5 | 1.74× faster |
| 3D vector component-wise multiplication | pre-existing rows | 442.5 | 252.9 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,000.5 | 12,000.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,850.5 | 5,600.5 | 1.76× faster |
| Output reuse: signbit | 8 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| integer operator.power | 1,024 elements, int64 | 2,088.1 | 1,186.3 | 1.76× faster |
| minimum | 3 elements | 434.9 | 246.7 | 1.76× faster |
| take | 1,024 elements | 2,608.0 | 1,475.0 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,600.0 | 2,600.0 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,200.0 | 3,500.0 | 1.77× faster |
| Arguments: bincount weights | 8 elements | 620.0 | 350.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 3,100.0 | 1.77× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,050.0 | 590.0 | 1.78× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 2,300.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,000.0 | 560.0 | 1.79× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,620.0 | 905.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,300.0 | 2,400.0 | 1.79× faster |
| integer abs | 1,024 elements, int64 | 692.6 | 386.4 | 1.79× faster |
| 2D vector component-wise multiplication | pre-existing rows | 439.5 | 245.1 | 1.79× faster |
| arcsinh | 3 elements | 395.5 | 220.5 | 1.79× faster |
| bitwise or | 1,024 elements | 763.4 | 425.4 | 1.79× faster |
| isscalar | 3 elements | 905.5 | 504.5 | 1.79× faster |
| var | 3 elements | 11,522.7 | 6,403.6 | 1.80× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 1,000.0 | 1.80× faster |
| rint | 3 elements | 398.5 | 221.0 | 1.80× faster |
| rint | 1,024 elements | 815.5 | 452.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 2,600.0 | 1.81× faster |
| arctan | 3 elements | 378.5 | 209.0 | 1.81× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,450.0 | 800.0 | 1.81× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 550.0 | 1.82× faster |
| fmin | 3 elements | 581.5 | 319.5 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,300.0 | 1.83× faster |
| Output reuse: round | 512 × 3, float64 | 2,100.0 | 1,150.0 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,400.0 | 3,500.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,701.0 | 12,400.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,800.0 | 1.83× faster |
| integer absolute | 1,024 elements, int64 | 703.3 | 382.4 | 1.84× faster |
| normalize | 1,024 elements | 3,319.8 | 1,800.0 | 1.84× faster |
| log10 | 3 elements | 412.5 | 223.5 | 1.85× faster |
| integer pow | 1,024 elements, int64 | 2,019.7 | 1,092.8 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,950.5 | 12,400.0 | 1.85× faster |
| atleast 2d | 1,024 elements | 587.0 | 316.5 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,000.0 | 12,400.0 | 1.85× faster |
| integer power | 1,024 elements, int64 | 2,031.0 | 1,094.1 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: subtract | 8 × 3, float64 | 650.0 | 350.0 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,301.0 | 12,000.0 | 1.86× faster |
| log2 | 1,024 elements | 5,739.1 | 3,086.0 | 1.86× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.1 | 360.0 | 1.86× faster |
| bincount | 3 elements | 473.0 | 254.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,100.0 | 2,200.0 | 1.86× faster |
| integer operator.absolute | 1,024 elements, int64 | 708.4 | 380.0 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,300.0 | 1.87× faster |
| sinh | 3 elements | 484.0 | 258.5 | 1.87× faster |
| empty like | 3 elements | 374.5 | 200.0 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,100.0 | 11,801.0 | 1.87× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 750.0 | 400.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,500.0 | 2,400.0 | 1.88× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,250.5 | 1,200.0 | 1.88× faster |
| exp | 3 elements | 413.5 | 220.0 | 1.88× faster |
| 3D vector addition | pre-existing rows | 444.6 | 236.5 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 852.6 | 453.5 | 1.88× faster |
| 2D vector addition | pre-existing rows | 438.9 | 233.3 | 1.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,800.0 | 2,550.0 | 1.88× faster |
| Output reuse: log2 | 512 × 3, float64 | 8,060.1 | 4,280.1 | 1.88× faster |
| Array protocol: unpickle | 3 int64 elements | 5,211.7 | 2,763.9 | 1.89× faster |
| Output reuse: add | 8 × 3, float64 | 660.0 | 350.0 | 1.89× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 585.1 | 310.1 | 1.89× faster |
| 3D vector subtraction | pre-existing rows | 436.3 | 231.0 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 1,800.0 | 1.89× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 78,086.0 | 41,335.5 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,350.0 | 6,000.0 | 1.89× faster |
| Array method: flatten | 1,024 elements | 499.3 | 263.9 | 1.89× faster |
| log | 3 elements | 422.0 | 223.0 | 1.89× faster |
| arange | 1,024 elements | 803.1 | 423.9 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,550.0 | 11,900.0 | 1.89× faster |
| bitwise invert | 1,024 elements | 607.7 | 319.9 | 1.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| where(condition): 2d | 8 × 2 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,390.0 | 730.0 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 1,050.0 | 1.90× faster |
| 2D vector subtraction | pre-existing rows | 435.4 | 228.3 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,200.0 | 2,200.0 | 1.91× faster |
| bitwise not | 1,024 elements | 607.1 | 317.5 | 1.91× faster |
| arctan2 | 3 elements | 443.6 | 231.6 | 1.92× faster |
| arcsin | 3 elements | 445.5 | 232.5 | 1.92× faster |
| Arguments: take clip | 8 × 3, float64 | 1,380.1 | 720.0 | 1.92× faster |
| Output reuse: log | 512 × 3, float64 | 7,515.1 | 3,920.1 | 1.92× faster |
| where(condition): 2d | 512 × 2 | 5,630.1 | 2,935.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,950.0 | 10,400.0 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,300.0 | 11,100.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,600.0 | 5,000.0 | 1.92× faster |
| Array method: astype | 3 elements | 404.4 | 210.6 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,000.5 | 2,600.0 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,700.0 | 10,750.5 | 1.93× faster |
| Output reuse: sign | 8 × 3, float64 | 520.0 | 270.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 3,000.0 | 1.93× faster |
| integer negative | 1,024 elements, int64 | 630.3 | 325.9 | 1.93× faster |
| logical xor | 3 elements | 446.4 | 230.3 | 1.94× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,530.2 | 6,970.1 | 1.94× faster |
| log1p | 3 elements | 419.0 | 215.5 | 1.94× faster |
| Output reuse: take | 8 × 3, float64 | 1,990.1 | 1,020.0 | 1.95× faster |
| matmul | 1,024 elements | 931.0 | 476.9 | 1.95× faster |
| logical or | 3 elements | 437.0 | 223.6 | 1.95× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.5 | 2,200.0 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,050.5 | 12,300.0 | 1.96× faster |
| Output reuse: invert | 8 × 3, int64 | 450.0 | 230.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,700.0 | 2,400.0 | 1.96× faster |
| Output reuse: sqrt | 8 × 3, float64 | 480.0 | 245.0 | 1.96× faster |
| Output reuse: rint | 8 × 3, float64 | 490.0 | 250.0 | 1.96× faster |
| log2 | 3 elements | 417.0 | 212.5 | 1.96× faster |
| Array protocol: pickle | 1,024 int64 elements | 9,058.4 | 4,606.8 | 1.97× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,700.0 | 9,000.0 | 1.97× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 13,800.0 | 7,000.5 | 1.97× faster |
| logical or | 1,024 elements | 1,738.2 | 881.6 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,550.0 | 1,800.0 | 1.97× faster |
| frombuffer | 1,024 elements | 363.0 | 184.0 | 1.97× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,364.8 | 691.1 | 1.97× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,555.0 | 1,800.0 | 1.97× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 8,500.5 | 4,300.0 | 1.98× faster |
| bitwise xor | 1,024 elements | 770.4 | 389.6 | 1.98× faster |
| integer true divide | 1,024 elements, int64 | 2,511.4 | 1,267.0 | 1.98× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,150.0 | 3,100.0 | 1.98× faster |
| ndim | 1,024 elements | 313.0 | 157.5 | 1.99× faster |
| not equal | 3 elements | 423.7 | 213.0 | 1.99× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,300.0 | 9,700.0 | 1.99× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,300.0 | 10,200.0 | 1.99× faster |
| squared distance | 1,024 elements | 1,746.4 | 876.6 | 1.99× faster |
| ndim | 3 elements | 313.0 | 157.0 | 1.99× faster |
| operator.xor | 1,024 elements | 776.8 | 389.3 | 2.00× faster |
| log1p | 1,024 elements | 6,894.6 | 3,452.5 | 2.00× faster |
| integer pow | 3 elements, int64 | 398.6 | 199.6 | 2.00× faster |
| arcsinh | 1,024 elements | 19,023.7 | 9,520.1 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 550.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 750.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 750.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| sqrt out | 8 elements | 480.0 | 240.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,800.0 | 2,400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 500.0 | 250.0 | 2.00× faster |
| Output reuse: left shift | 8 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| isfinite | 3 elements | 403.5 | 201.0 | 2.01× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,275.1 | 5,110.0 | 2.01× faster |
| diagonal | 32 × 32 | 969.0 | 481.5 | 2.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 7,350.0 | 2.01× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,750.5 | 9,300.0 | 2.02× faster |
| integer divide | 1,024 elements, int64 | 2,548.9 | 1,264.2 | 2.02× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,539.6 | 1,258.3 | 2.02× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 31,120.4 | 15,410.2 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,501.0 | 9,650.5 | 2.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,400.0 | 9,600.0 | 2.02× faster |
| isscalar | 1,024 elements | 926.0 | 457.5 | 2.02× faster |
| integer not equal | 3 elements, int64 | 431.9 | 212.9 | 2.03× faster |
| isnan | 3 elements | 416.0 | 205.0 | 2.03× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,450.0 | 1,700.0 | 2.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,450.0 | 1,700.0 | 2.03× faster |
| Array method: copy | 1,024 elements | 555.6 | 273.6 | 2.03× faster |
| integer operator.add | 1,024 elements, int64 | 836.9 | 411.5 | 2.03× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,801.0 | 11,700.0 | 2.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,500.5 | 2.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,100.0 | 7,400.0 | 2.04× faster |
| squeeze | 1 × 16 × 64 | 392.0 | 192.0 | 2.04× faster |
| integer operator.negative | 1,024 elements, int64 | 658.1 | 322.2 | 2.04× faster |
| ceil | 3 elements | 413.3 | 202.2 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 920.1 | 450.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,200.0 | 2.05× faster |
| abs | 1,024 elements | 666.4 | 325.5 | 2.05× faster |
| integer power | 3 elements, int64 | 407.7 | 199.1 | 2.05× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,150.0 | 3,000.0 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,100.0 | 2,000.0 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,100.0 | 2,000.0 | 2.05× faster |
| frombuffer | 3 elements | 378.5 | 184.5 | 2.05× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 31,345.4 | 15,270.2 | 2.05× faster |
| arccos | 3 elements | 378.4 | 184.3 | 2.05× faster |
| integer greater | 3 elements, int64 | 400.0 | 194.7 | 2.05× faster |
| arctan | 1,024 elements | 6,388.1 | 3,102.0 | 2.06× faster |
| less equal | 3 elements | 384.8 | 186.7 | 2.06× faster |
| tan | 3 elements | 383.6 | 186.0 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,600.0 | 2.06× faster |
| negative | 1,024 elements | 628.8 | 304.8 | 2.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,201.0 | 9,300.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,200.0 | 3,000.0 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,550.5 | 2,200.0 | 2.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,000.0 | 8,200.5 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,350.0 | 650.0 | 2.08× faster |
| size | 3 elements | 362.5 | 174.5 | 2.08× faster |
| fmax | 3 elements | 603.5 | 290.5 | 2.08× faster |
| fmin.different | 3 elements | 499.0 | 240.0 | 2.08× faster |
| maximum | 3 elements | 449.6 | 216.2 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,200.0 | 2,500.0 | 2.08× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,810.0 | 1,350.0 | 2.08× faster |
| Output reuse: negative | 8 × 3, float64 | 510.0 | 245.0 | 2.08× faster |
| size | 1,024 elements | 363.5 | 174.5 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,400.0 | 2.08× faster |
| Output reuse: abs | 8 × 3, float64 | 500.0 | 240.0 | 2.08× faster |
| Output reuse: positive | 8 × 3, float64 | 500.0 | 240.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 2,300.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 2,300.0 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,300.0 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,300.0 | 2.09× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,880.1 | 1,380.0 | 2.09× faster |
| floor | 3 elements | 402.6 | 192.7 | 2.09× faster |
| dot | 1,024 elements | 756.6 | 362.1 | 2.09× faster |
| integer equal | 3 elements, int64 | 402.1 | 192.2 | 2.09× faster |
| 2D vector component-wise division | pre-existing rows | 425.0 | 203.1 | 2.09× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,050.5 | 4,800.0 | 2.09× faster |
| integer mod | 3 elements, int64 | 416.1 | 198.7 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,900.0 | 9,500.0 | 2.09× faster |
| arange | 3 elements | 483.6 | 230.8 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,350.0 | 9,700.0 | 2.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,050.0 | 500.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,000.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,100.5 | 1,000.0 | 2.10× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.5 | 1,900.0 | 2.11× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 47,200.5 | 22,400.0 | 2.11× faster |
| Output reuse: right shift | 8 × 3, int64 | 780.0 | 370.0 | 2.11× faster |
| equal | 3 elements | 420.6 | 199.5 | 2.11× faster |
| 3D vector component-wise division | pre-existing rows | 432.6 | 204.7 | 2.11× faster |
| empty like | 1,024 elements | 410.0 | 194.0 | 2.11× faster |
| sign | 3 elements | 376.8 | 178.2 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,500.5 | 7,800.0 | 2.12× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,700.2 | 4,110.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,200.0 | 3,400.0 | 2.12× faster |
| logical and | 3 elements | 416.8 | 196.8 | 2.12× faster |
| integer less equal | 3 elements, int64 | 401.4 | 189.5 | 2.12× faster |
| diagonal | 1 × 3 | 946.0 | 446.5 | 2.12× faster |
| Output reuse: ceil | 8 × 3, float64 | 530.0 | 250.0 | 2.12× faster |
| integer greater equal | 3 elements, int64 | 403.8 | 190.1 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,360.0 | 640.0 | 2.12× faster |
| integer less | 3 elements, int64 | 400.2 | 188.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 2,300.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,700.0 | 4,550.0 | 2.13× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 750.5 | 2.13× faster |
| integer remainder | 3 elements, int64 | 420.0 | 197.0 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,200.0 | 9,000.0 | 2.13× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 750.0 | 2.13× faster |
| column stack | 1,024 elements | 3,025.0 | 1,417.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,600.0 | 5,900.0 | 2.14× faster |
| expm1 | 3 elements | 689.0 | 322.5 | 2.14× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,900.0 | 5,100.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,450.5 | 2,550.0 | 2.14× faster |
| invert | 1,024 elements | 639.1 | 298.6 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 700.0 | 2.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 700.0 | 2.14× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 900.0 | 420.0 | 2.14× faster |
| Output reuse: fabs | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,355.2 | 6,230.1 | 2.14× faster |
| Output reuse: vecdot | 8 × 3, float64 | 990.0 | 460.0 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 420.6 | 195.4 | 2.15× faster |
| sin | 3 elements | 409.3 | 189.8 | 2.16× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,400.0 | 11,300.5 | 2.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,400.0 | 2,500.0 | 2.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,800.5 | 11,000.0 | 2.16× faster |
| bitwise or | 3 elements | 416.3 | 192.3 | 2.16× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| right shift | 3 elements | 409.5 | 188.6 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,300.0 | 2.17× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 47,650.5 | 21,900.0 | 2.18× faster |
| integer positive | 3 elements, int64 | 363.1 | 166.7 | 2.18× faster |
| cos | 3 elements | 402.3 | 184.6 | 2.18× faster |
| integer divmod | 3 elements, int64 | 989.5 | 453.9 | 2.18× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,300.5 | 11,600.0 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,650.0 | 2.18× faster |
| isinf | 3 elements | 436.5 | 200.0 | 2.18× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,515.1 | 3,900.0 | 2.18× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,745.1 | 2,630.0 | 2.18× faster |
| integer multiply | 3 elements, int64 | 403.9 | 184.8 | 2.19× faster |
| integer subtract | 3 elements, int64 | 400.6 | 183.1 | 2.19× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 726.5 | 332.0 | 2.19× faster |
| bitwise and | 3 elements | 414.2 | 189.2 | 2.19× faster |
| less | 3 elements | 424.3 | 193.7 | 2.19× faster |
| integer abs | 3 elements, int64 | 364.5 | 166.4 | 2.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,850.0 | 5,400.0 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 2,500.0 | 2.20× faster |
| in-place mod | 3 elements | 1,100.0 | 500.0 | 2.20× faster |
| integer absolute | 3 elements, int64 | 365.9 | 166.3 | 2.20× faster |
| logical not | 3 elements | 377.6 | 171.3 | 2.20× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,850.0 | 2,200.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,850.5 | 2,200.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 2,400.0 | 2.21× faster |
| invert | 3 elements | 367.7 | 166.5 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,900.0 | 2.21× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,570.1 | 710.0 | 2.21× faster |
| greater | 3 elements | 431.0 | 194.7 | 2.21× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,550.0 | 700.0 | 2.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,550.0 | 700.0 | 2.21× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,550.0 | 700.0 | 2.21× faster |
| repeat | 1,024 elements | 2,691.0 | 1,215.0 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,600.0 | 10,200.0 | 2.22× faster |
| left shift | 3 elements | 425.0 | 191.8 | 2.22× faster |
| bitwise invert | 3 elements | 372.7 | 168.1 | 2.22× faster |
| bitwise xor | 3 elements | 429.5 | 193.3 | 2.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,000.5 | 2,700.0 | 2.22× faster |
| bitwise not | 3 elements | 370.4 | 166.3 | 2.23× faster |
| positive | 3 elements | 371.4 | 166.6 | 2.23× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 670.0 | 300.0 | 2.23× faster |
| Output reuse: clip | 512 × 3, float64 | 3,530.1 | 1,580.0 | 2.23× faster |
| Array protocol: pickle | 3 int64 elements | 8,345.6 | 3,735.1 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,800.0 | 10,200.0 | 2.24× faster |
| integer minimum | 3 elements, int64 | 402.6 | 179.7 | 2.24× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,160.1 | 1,410.0 | 2.24× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,245.1 | 2,340.0 | 2.24× faster |
| integer add | 3 elements, int64 | 408.5 | 181.7 | 2.25× faster |
| greater equal | 3 elements | 442.8 | 196.9 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| where(condition): 1d | 512 elements | 1,600.0 | 710.0 | 2.25× faster |
| integer operator.invert | 1,024 elements, int64 | 671.0 | 297.7 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,301.0 | 12,100.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,901.0 | 8,800.0 | 2.26× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,500.0 | 2.27× faster |
| squared length | 1,024 elements | 808.0 | 356.2 | 2.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,600.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,600.0 | 11,700.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,200.5 | 11,500.0 | 2.28× faster |
| hypot | 3 elements | 455.8 | 199.7 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,950.0 | 10,050.5 | 2.28× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 350.0 | 2.29× faster |
| in-place right shift | 1,024 elements | 1,600.0 | 700.0 | 2.29× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,130.2 | 3,990.1 | 2.29× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 17,400.5 | 7,600.0 | 2.29× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 36,390.5 | 15,830.2 | 2.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,500.0 | 5,000.0 | 2.30× faster |
| Output reuse: fmax | 8 × 3, float64 | 690.0 | 300.0 | 2.30× faster |
| inner | 1,024 elements | 989.5 | 428.5 | 2.31× faster |
| integer negative | 3 elements, int64 | 384.5 | 166.4 | 2.31× faster |
| integer operator.multiply | 3 elements, int64 | 463.4 | 200.4 | 2.31× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 3,200.0 | 2.31× faster |
| interp.periodic | 1,024 elements | 41,192.0 | 17,780.7 | 2.32× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,620.0 | 1,130.0 | 2.32× faster |
| operator.matmul | 1,024 elements | 1,014.5 | 437.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,300.5 | 11,300.0 | 2.33× faster |
| sqrt | 3 elements | 369.0 | 158.4 | 2.33× faster |
| absolute | 1,024 elements | 693.4 | 297.3 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: cos | 512 × 3, float64 | 8,590.1 | 3,680.0 | 2.33× faster |
| 3D vector absolute value | pre-existing rows | 380.1 | 162.7 | 2.34× faster |
| 2D vector absolute value | pre-existing rows | 379.0 | 162.2 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,600.0 | 10,100.0 | 2.34× faster |
| operator.divmod | 3 elements | 1,160.9 | 495.9 | 2.34× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,100.0 | 2,600.0 | 2.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,600.5 | 7,500.0 | 2.35× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,550.5 | 9,600.0 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,900.0 | 2,500.0 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,900.0 | 2,500.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 2,500.0 | 2.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,900.5 | 9,700.0 | 2.36× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,901.0 | 9,700.0 | 2.36× faster |
| Output reuse: maximum | 8 × 3, float64 | 685.0 | 290.0 | 2.36× faster |
| array split | 1,024 elements | 9,499.6 | 4,009.6 | 2.37× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,006.5 | 3,378.3 | 2.37× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,400.0 | 2,700.0 | 2.37× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,600.0 | 3,200.0 | 2.38× faster |
| abs | 3 elements | 377.2 | 158.8 | 2.38× faster |
| Output reuse: fmin | 8 × 3, float64 | 690.0 | 290.0 | 2.38× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,880.1 | 2,460.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| fromiter | 3 elements | 1,004.0 | 419.5 | 2.39× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,200.5 | 7,600.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,100.5 | 3,800.0 | 2.39× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,630.0 | 680.0 | 2.40× faster |
| operator.divmod | 1,024 elements | 10,241.6 | 4,270.1 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| in-place floor divide | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| 2D vector unary plus | pre-existing rows | 396.9 | 165.3 | 2.40× faster |
| absolute | 3 elements | 382.9 | 159.2 | 2.41× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 7,400.0 | 2.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,700.0 | 3,200.0 | 2.41× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,760.0 | 730.0 | 2.41× faster |
| copy | 3 elements | 652.5 | 269.5 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,950.0 | 4,100.0 | 2.43× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| integer operator.power | 3 elements, int64 | 471.2 | 193.8 | 2.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,900.5 | 9,400.5 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| in-place mod | 1,024 elements | 8,300.0 | 3,400.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,750.0 | 4,400.0 | 2.44× faster |
| result type | 3 elements | 269.0 | 110.1 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 900.0 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 2,000.0 | 2.45× faster |
| result type | 1,024 elements | 269.5 | 109.9 | 2.45× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,460.0 | 1,000.0 | 2.46× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 650.0 | 2.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,500.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 850.0 | 2.47× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,800.0 | 6,800.0 | 2.47× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 17,300.0 | 7,000.0 | 2.47× faster |
| integer operator.remainder | 3 elements, int64 | 474.3 | 191.9 | 2.47× faster |
| integer operator.greater | 3 elements, int64 | 466.4 | 188.6 | 2.47× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 2,300.0 | 2.48× faster |
| divmod | 3 elements | 1,008.6 | 406.8 | 2.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,200.0 | 2,900.0 | 2.48× faster |
| 3D vector unary plus | pre-existing rows | 402.5 | 161.8 | 2.49× faster |
| integer maximum | 3 elements, int64 | 447.0 | 179.6 | 2.49× faster |
| arccos | 1,024 elements | 6,803.3 | 2,722.3 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,250.0 | 2,100.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,500.0 | 4,600.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 725.0 | 290.0 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 500.0 | 200.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,250.5 | 2,900.0 | 2.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.5 | 1,600.0 | 2.50× faster |
| operator.left shift | 3 elements | 474.9 | 188.9 | 2.51× faster |
| nonzero | 3 elements | 742.0 | 294.5 | 2.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 2,100.0 | 2.52× faster |
| negative | 3 elements | 405.3 | 160.5 | 2.53× faster |
| integer operator.bitwise or | 3 elements, int64 | 555.7 | 220.0 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| Output reuse: hypot | 8 × 3, float64 | 860.1 | 340.0 | 2.53× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,050.0 | 1,600.0 | 2.53× faster |
| operator.right shift | 3 elements | 501.7 | 198.1 | 2.53× faster |
| Output reuse: take | 512 × 3, float64 | 4,280.1 | 1,690.0 | 2.53× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,650.1 | 3,810.0 | 2.53× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| integer operator.absolute | 3 elements, int64 | 414.3 | 163.4 | 2.54× faster |
| argmax | 1,024 elements | 1,810.5 | 714.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,850.0 | 2,700.0 | 2.54× faster |
| arcsin | 1,024 elements | 7,172.1 | 2,825.5 | 2.54× faster |
| integer operator.add | 3 elements, int64 | 462.9 | 182.3 | 2.54× faster |
| cumprod | 1,024 elements | 5,617.0 | 2,209.2 | 2.54× faster |
| integer operator.greater equal | 3 elements, int64 | 477.7 | 187.8 | 2.54× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 29,560.4 | 11,620.1 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,200.0 | 2.55× faster |
| integer operator.subtract | 3 elements, int64 | 454.3 | 178.2 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,400.0 | 2,900.0 | 2.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,400.5 | 2,900.0 | 2.55× faster |
| exp | 1,024 elements | 5,639.1 | 2,209.0 | 2.55× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,975.0 | 1,165.0 | 2.55× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,800.0 | 5,400.0 | 2.56× faster |
| integer operator.equal | 3 elements, int64 | 476.1 | 186.3 | 2.56× faster |
| Array method: prod | 3 elements | 788.0 | 308.0 | 2.56× faster |
| bool | scalar 3 | 339.0 | 132.5 | 2.56× faster |
| bool | scalar 1,024 | 339.0 | 132.5 | 2.56× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| operator.floordiv | 3 elements | 485.2 | 189.2 | 2.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,650.0 | 2,200.0 | 2.57× faster |
| integer mod | 1,024 elements, int64 | 7,846.4 | 3,054.0 | 2.57× faster |
| integer operator.less equal | 3 elements, int64 | 499.8 | 194.5 | 2.57× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 720.0 | 280.0 | 2.57× faster |
| reshape | 1,024 elements | 981.0 | 381.5 | 2.57× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,900.0 | 2.58× faster |
| integer operator.positive | 3 elements, int64 | 416.0 | 161.3 | 2.58× faster |
| integer operator.invert | 3 elements, int64 | 416.3 | 161.3 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,100.0 | 7,400.0 | 2.58× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,550.0 | 600.0 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 2,200.0 | 2.59× faster |
| integer operator.bitwise and | 3 elements, int64 | 517.2 | 199.5 | 2.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 14,000.0 | 5,400.0 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| integer operator.not equal | 3 elements, int64 | 482.6 | 185.6 | 2.60× faster |
| random.rand | 3 elements | 768.5 | 295.5 | 2.60× faster |
| integer remainder | 1,024 elements, int64 | 7,935.5 | 3,049.5 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,150.5 | 2.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,350.0 | 2,050.0 | 2.61× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| nanmin | 1,024 elements, finite/NaN | 4,074.6 | 1,560.0 | 2.61× faster |
| Output reuse: not equal | 8 × 3, float64 | 680.0 | 260.0 | 2.62× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 680.0 | 260.0 | 2.62× faster |
| vstack | 1,024 elements | 2,901.0 | 1,108.0 | 2.62× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,200.0 | 840.0 | 2.62× faster |
| prod | 1,024 elements | 2,837.5 | 1,082.0 | 2.62× faster |
| operator.xor | 3 elements | 488.0 | 186.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,900.5 | 3,000.0 | 2.63× faster |
| shape | 3 elements | 342.5 | 130.0 | 2.63× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,110.0 | 800.0 | 2.64× faster |
| shape | 1,024 elements | 343.0 | 130.0 | 2.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,750.0 | 1,800.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 2,500.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,600.0 | 2,500.0 | 2.64× faster |
| copysign | 1,024 elements | 1,468.0 | 555.5 | 2.64× faster |
| where | 1,024 elements | 1,876.6 | 709.9 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,400.0 | 3,550.5 | 2.65× faster |
| copy | 1,024 elements | 975.0 | 368.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,600.0 | 5,500.0 | 2.65× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| array split | 3 elements | 8,240.6 | 3,081.0 | 2.67× faster |
| column stack | 3 elements | 1,947.5 | 727.0 | 2.68× faster |
| Output reuse: copysign | 8 × 3, float64 | 670.0 | 250.0 | 2.68× faster |
| integer operator.negative | 3 elements, int64 | 437.5 | 163.2 | 2.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,600.0 | 7,300.0 | 2.68× faster |
| Array method: all | 1,024 elements | 2,309.1 | 859.7 | 2.69× faster |
| nanmax | 1,024 elements, finite/NaN | 4,181.6 | 1,556.5 | 2.69× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,080.1 | 1,510.0 | 2.70× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,220.0 | 450.0 | 2.71× faster |
| Array method: sum | 1,024 elements | 911.8 | 336.2 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,950.0 | 2.72× faster |
| Output reuse: less | 8 × 3, float64 | 680.0 | 250.0 | 2.72× faster |
| Output reuse: greater | 8 × 3, float64 | 680.0 | 250.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,600.0 | 9,400.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,450.5 | 2,000.0 | 2.73× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 710.0 | 260.1 | 2.73× faster |
| Output reuse: minimum | 8 × 3, float64 | 710.0 | 260.0 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,300.0 | 6,700.0 | 2.73× faster |
| unravel index | 3 elements | 930.5 | 340.5 | 2.73× faster |
| Output reuse: exp | 512 × 3, float64 | 8,045.1 | 2,940.0 | 2.74× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,400.5 | 3,800.0 | 2.74× faster |
| sin out | 512 elements | 3,890.1 | 1,420.0 | 2.74× faster |
| integer divmod | 1,024 elements, int64 | 9,474.9 | 3,448.9 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,800.0 | 3,200.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,400.0 | 1,600.0 | 2.75× faster |
| Output reuse: equal | 8 × 3, float64 | 660.0 | 240.0 | 2.75× faster |
| array equal | 1,024 elements | 2,237.0 | 813.0 | 2.75× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 17,350.5 | 6,300.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,550.5 | 8,900.0 | 2.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,000.0 | 2,900.0 | 2.76× faster |
| log10 | 1,024 elements | 8,569.6 | 3,101.5 | 2.76× faster |
| 2D vector negation | pre-existing rows | 431.2 | 156.0 | 2.76× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,880.0 | 1,400.0 | 2.77× faster |
| Array method: max | 3 elements | 628.1 | 226.5 | 2.77× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,030.0 | 1,090.1 | 2.78× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 2,050.5 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,750.5 | 8,900.0 | 2.78× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,100.5 | 2,900.0 | 2.79× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,040.0 | 730.0 | 2.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| round.decimals | 3 elements | 3,383.5 | 1,208.0 | 2.80× faster |
| 3D vector negation | pre-existing rows | 435.0 | 155.3 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| transpose | 1 × 3 | 568.0 | 202.0 | 2.81× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: greater equal | 8 × 3, float64 | 690.0 | 245.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,200.0 | 2,200.0 | 2.82× faster |
| Output reuse: round | 8 × 3, float64 | 1,325.1 | 470.0 | 2.82× faster |
| integer operator.less | 3 elements, int64 | 567.1 | 201.0 | 2.82× faster |
| transpose | 16 × 64 | 570.5 | 202.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,400.5 | 9,700.5 | 2.82× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 17,800.0 | 6,300.0 | 2.83× faster |
| Array method: min | 3 elements | 648.7 | 229.4 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: less equal | 8 × 3, float64 | 680.0 | 240.0 | 2.83× faster |
| cos | 1,024 elements | 6,862.0 | 2,416.4 | 2.84× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,250.0 | 2,200.0 | 2.84× faster |
| Output reuse: sin | 512 × 3, float64 | 9,675.2 | 3,405.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,150.5 | 9,200.0 | 2.84× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,350.5 | 6,800.0 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,420.0 | 850.0 | 2.85× faster |
| Output reuse: log10 | 512 × 3, float64 | 12,080.1 | 4,230.1 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| integer positive | 1,024 elements, int64 | 681.5 | 237.3 | 2.87× faster |
| vstack | 3 elements | 2,278.5 | 792.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 2,050.5 | 2.88× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,700.0 | 2.88× faster |
| integer operator.positive | 1,024 elements, int64 | 700.8 | 242.0 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,050.5 | 9,300.5 | 2.91× faster |
| integer true divide | 3 elements, int64 | 919.3 | 315.6 | 2.91× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,100.5 | 9,300.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,400.0 | 2.92× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| operator.floordiv | 1,024 elements | 8,044.5 | 2,757.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 11,400.0 | 3,900.0 | 2.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| count nonzero | 3 elements | 428.5 | 146.5 | 2.92× faster |
| integer divide | 3 elements, int64 | 917.2 | 313.4 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 22,700.0 | 7,750.0 | 2.93× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,140.0 | 730.0 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,700.0 | 2.94× faster |
| array equiv | 1,024 elements | 2,847.0 | 961.5 | 2.96× faster |
| sin | 1,024 elements | 6,831.9 | 2,306.0 | 2.96× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,785.1 | 940.0 | 2.96× faster |
| int64 | scalar 3 | 384.0 | 129.5 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,450.5 | 8,900.0 | 2.97× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.0 | 1,800.0 | 2.97× faster |
| Output reuse: positive | 512 × 3, float64 | 1,100.0 | 370.0 | 2.97× faster |
| rad2deg | 1,024 elements | 1,842.7 | 616.8 | 2.99× faster |
| reshape | 3 elements | 1,063.0 | 355.5 | 2.99× faster |
| Arguments: index range | 512 × 3, float64 | 27,570.4 | 9,220.2 | 2.99× faster |
| integer floor divide | 1,024 elements, int64 | 7,966.1 | 2,663.1 | 2.99× faster |
| ptp | 1,024 elements | 2,936.0 | 980.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 500.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,901.0 | 2,300.0 | 3.00× faster |
| random.randint | 1,024 elements | 17,991.7 | 5,992.1 | 3.00× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,720.0 | 570.0 | 3.02× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,250.0 | 3.02× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,650.0 | 2,200.0 | 3.02× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,750.5 | 1,900.0 | 3.03× faster |
| Arguments: interp period | 512 elements | 19,065.2 | 6,295.1 | 3.03× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,250.5 | 1,400.0 | 3.04× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,250.5 | 1,400.0 | 3.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| isneginf | 1,024 elements | 2,089.5 | 684.0 | 3.05× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| around.decimals | 3 elements | 3,345.5 | 1,091.0 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,001.0 | 8,800.0 | 3.07× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,720.0 | 560.0 | 3.07× faster |
| degrees | 1,024 elements | 1,795.1 | 584.2 | 3.07× faster |
| Output reuse: stack | 8 × 3, float64 | 2,990.1 | 970.0 | 3.08× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,850.0 | 600.0 | 3.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.5 | 2,200.0 | 3.09× faster |
| interp.unordered | 3 elements | 988.0 | 318.5 | 3.10× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,600.5 | 1,800.0 | 3.11× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 514.0 | 164.5 | 3.12× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| eye | 2 × 2 | 1,229.0 | 393.0 | 3.13× faster |
| interp | 3 elements | 983.0 | 314.0 | 3.13× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| Array protocol: iter | 3 int64 elements | 887.9 | 283.3 | 3.13× faster |
| split | 3 elements | 10,526.6 | 3,356.0 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 700.0 | 3.14× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,505.1 | 1,750.0 | 3.15× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,510.0 | 480.0 | 3.15× faster |
| intp | scalar 1,024 | 408.0 | 129.5 | 3.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,650.0 | 3.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| int64 | scalar 1,024 | 410.5 | 129.5 | 3.17× faster |
| sort | 3 elements, non-monotonic | 1,086.0 | 342.5 | 3.17× faster |
| distance | 1,024 elements | 2,980.3 | 937.1 | 3.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,500.0 | 3.20× faster |
| intp | scalar 3 | 414.5 | 129.5 | 3.20× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,395.0 | 1,060.0 | 3.20× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,810.1 | 565.1 | 3.20× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,550.5 | 3.22× faster |
| diag | 3 elements | 1,345.0 | 417.0 | 3.23× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,650.5 | 1,750.0 | 3.23× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| searchsorted | 1,024 elements | 15,261.7 | 4,720.6 | 3.23× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 18,565.3 | 5,740.1 | 3.23× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,305.1 | 710.0 | 3.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.5 | 1,000.0 | 3.25× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,800.0 | 6,700.0 | 3.25× faster |
| integer operator.true divide | 3 elements, int64 | 973.5 | 298.5 | 3.26× faster |
| diag | 32 elements | 1,652.0 | 506.5 | 3.26× faster |
| stack | 1,024 elements | 3,421.9 | 1,048.7 | 3.26× faster |
| fliplr | 3 elements | 505.0 | 154.5 | 3.27× faster |
| Output reuse: clip | 8 × 3, float64 | 2,420.1 | 740.0 | 3.27× faster |
| diff | 1,024 elements | 3,483.5 | 1,064.5 | 3.27× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,550.0 | 2,000.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 728.5 | 220.6 | 3.30× faster |
| argmin | 1,024 elements | 1,771.0 | 535.5 | 3.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,200.5 | 6,400.0 | 3.31× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 600.5 | 3.33× faster |
| outer | 1,024 elements | 11,283.6 | 3,385.5 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| fliplr | 1,024 elements | 520.0 | 155.0 | 3.35× faster |
| Array method: any | 3 elements | 1,479.0 | 440.5 | 3.36× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,320.0 | 690.0 | 3.36× faster |
| eye | 32 × 32 | 1,694.5 | 503.0 | 3.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 954.2 | 282.4 | 3.38× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,590.0 | 470.0 | 3.38× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| Output reuse: tan | 512 × 3, float64 | 11,775.1 | 3,460.0 | 3.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,200.5 | 3.41× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,855.1 | 2,875.1 | 3.43× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| array equiv | 3 elements | 2,059.5 | 600.0 | 3.43× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,275.1 | 2,110.1 | 3.45× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 974.8 | 281.2 | 3.47× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,500.0 | 3.47× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,355.0 | 1,250.0 | 3.48× faster |
| trace | 1 × 3 | 1,490.0 | 427.0 | 3.49× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,300.0 | 3,800.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| split | 1,024 elements | 14,801.2 | 4,219.1 | 3.51× faster |
| Array protocol: reversed | 1,024 int64 elements | 38,653.0 | 10,946.6 | 3.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,300.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,200.0 | 4,000.0 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,800.0 | 3,600.0 | 3.56× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,990.0 | 1,120.0 | 3.56× faster |
| nonzero | 1,024 elements | 4,241.1 | 1,188.5 | 3.57× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 950.6 | 266.1 | 3.57× faster |
| array equal | 3 elements | 1,676.0 | 469.0 | 3.57× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,290.0 | 1,200.1 | 3.57× faster |
| Output reuse: copysign | 512 × 3, float64 | 2,110.0 | 590.0 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,350.5 | 4,000.0 | 3.59× faster |
| tan | 1,024 elements | 8,568.6 | 2,377.5 | 3.60× faster |
| Array protocol: iter | 1,024 int64 elements | 43,920.6 | 12,180.7 | 3.61× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,050.0 | 3.62× faster |
| isposinf | 1,024 elements | 2,747.5 | 758.0 | 3.62× faster |
| in-place bitwise xor | 1,024 elements | 1,450.0 | 400.0 | 3.62× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,930.1 | 2,730.0 | 3.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,200.0 | 3,900.0 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.5 | 1,400.0 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,500.0 | 3,700.0 | 3.65× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,060.0 | 290.0 | 3.66× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.5 | 1,200.0 | 3.67× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,930.0 | 1,070.0 | 3.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 14,700.0 | 4,000.0 | 3.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,250.0 | 3.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,800.0 | 1,300.0 | 3.69× faster |
| cumsum | 1,024 elements | 4,430.6 | 1,199.5 | 3.69× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 4,105.1 | 1,110.0 | 3.70× faster |
| Output reuse: radians | 512 × 3, float64 | 2,370.0 | 640.0 | 3.70× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,300.1 | 350.0 | 3.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,500.5 | 3,900.0 | 3.72× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 993.4 | 266.9 | 3.72× faster |
| positive | 1,024 elements | 900.6 | 241.2 | 3.73× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,270.1 | 340.0 | 3.74× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| frombuffer.offset | 1,024 elements | 730.0 | 194.0 | 3.76× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,290.1 | 1,140.0 | 3.76× faster |
| flatnonzero | 1,024 elements | 4,931.1 | 1,305.0 | 3.78× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,750.5 | 3,900.0 | 3.78× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,000.0 | 3,700.0 | 3.78× faster |
| Arguments: diff order axis | 512 × 3, float64 | 11,090.1 | 2,930.0 | 3.79× faster |
| broadcast arrays | 3 elements | 1,727.0 | 456.0 | 3.79× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 984.4 | 259.9 | 3.79× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 958.6 | 253.0 | 3.79× faster |
| matmul | 3 elements | 826.7 | 217.8 | 3.80× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,000.0 | 2,100.0 | 3.81× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,700.0 | 3,850.0 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,600.5 | 3,300.0 | 3.82× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,750.5 | 3,600.0 | 3.82× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,850.1 | 745.1 | 3.83× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,870.1 | 1,010.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,200.0 | 2,400.0 | 3.83× faster |
| stack | 3 elements | 2,543.0 | 662.3 | 3.84× faster |
| count nonzero | 1,024 elements | 1,108.0 | 288.5 | 3.84× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,450.5 | 3,500.0 | 3.84× faster |
| frombuffer.offset | 3 elements | 744.0 | 193.5 | 3.84× faster |
| full like | 1,024 elements | 1,315.0 | 342.0 | 3.85× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 989.4 | 256.4 | 3.86× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 970.9 | 251.0 | 3.87× faster |
| broadcast arrays | 1,024 elements | 1,770.5 | 457.0 | 3.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,100.0 | 540.0 | 3.89× faster |
| ravel multi index | 3 elements | 1,132.5 | 291.0 | 3.89× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,250.5 | 3,400.0 | 3.90× faster |
| full | 3 elements | 787.5 | 202.0 | 3.90× faster |
| moveaxis | 1 × 3 | 3,918.6 | 1,003.5 | 3.90× faster |
| ix  | 1,024 elements | 3,157.0 | 807.8 | 3.91× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,100.0 | 3.91× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 991.1 | 253.3 | 3.91× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,100.0 | 3,600.0 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,950.5 | 3,300.0 | 3.92× faster |
| Array method: sum | 3 elements | 640.7 | 163.2 | 3.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,900.0 | 1,500.0 | 3.93× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,150.0 | 800.0 | 3.94× faster |
| trace | 32 × 32 | 1,829.5 | 464.0 | 3.94× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,013.2 | 256.7 | 3.95× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,720.0 | 940.1 | 3.96× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,905.1 | 2,250.1 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,700.0 | 3,200.0 | 3.97× faster |
| full | 1,024 elements | 1,120.5 | 282.0 | 3.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 15,100.0 | 3,800.0 | 3.97× faster |
| Output reuse: sum | 512 × 3, float64 | 9,620.2 | 2,420.1 | 3.98× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,300.5 | 4,100.0 | 3.98× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,016.9 | 255.4 | 3.98× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,000.6 | 251.3 | 3.98× faster |
| broadcast shapes | 1,024 elements | 1,538.0 | 386.0 | 3.98× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,750.5 | 3,200.0 | 3.98× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,800.0 | 3,200.0 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 250.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,800.5 | 700.0 | 4.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,275.1 | 1,065.0 | 4.01× faster |
| rollaxis | 16 × 64 | 925.5 | 230.5 | 4.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,006.2 | 250.0 | 4.02× faster |
| ix  | 3 elements | 3,146.2 | 781.3 | 4.03× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,150.0 | 3,500.0 | 4.04× faster |
| moveaxis | 16 × 64 | 3,938.1 | 973.5 | 4.05× faster |
| flatnonzero | 3 elements | 1,604.0 | 396.5 | 4.05× faster |
| identity | 2 × 2 | 1,810.5 | 447.5 | 4.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,800.0 | 3,900.0 | 4.05× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,018.9 | 251.3 | 4.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,400.5 | 3,300.0 | 4.06× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,250.5 | 800.0 | 4.06× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,450.0 | 3,800.0 | 4.07× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,470.0 | 360.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,200.0 | 2,250.0 | 4.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,950.0 | 3,900.0 | 4.09× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,100.0 | 4.09× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,100.0 | 4.09× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,100.0 | 4.09× faster |
| sinh | 1,024 elements | 12,852.2 | 3,140.5 | 4.09× faster |
| broadcast shapes | 3 elements | 1,580.0 | 385.0 | 4.10× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,750.0 | 1,400.0 | 4.11× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,480.0 | 360.0 | 4.11× faster |
| where | 3 elements | 896.7 | 217.7 | 4.12× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,049.8 | 254.8 | 4.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,600.0 | 3,300.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,950.0 | 1,200.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 32,600.5 | 7,901.0 | 4.13× faster |
| Arguments: stack dtype | 8 × 3, float64 | 4,390.1 | 1,060.0 | 4.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,700.0 | 2,100.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 1,300.0 | 4.15× faster |
| Arguments: searchsorted right | 512 elements | 1,455.0 | 350.0 | 4.16× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,460.0 | 350.0 | 4.17× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,067.3 | 255.8 | 4.17× faster |
| 2D vector subtraction | existing row, tuple as left operand | 810.1 | 194.0 | 4.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| diff | 3 elements | 2,674.0 | 639.0 | 4.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,300.0 | 2,900.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| all | 1,024 elements | 2,756.4 | 646.7 | 4.26× faster |
| Arguments: var correction | 512 × 3, float64 | 29,875.4 | 7,005.1 | 4.26× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,735.0 | 1,110.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 750.0 | 4.27× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| 2D vector subtraction | existing row, tuple as right operand | 797.1 | 186.8 | 4.27× faster |
| integer operator.matmul | 3 elements, int64 | 832.3 | 194.8 | 4.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 32,100.5 | 7,500.0 | 4.28× faster |
| Arguments: clip aliases | 512 × 3, float64 | 4,025.0 | 940.0 | 4.28× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 807.0 | 188.4 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,000.0 | 3,500.0 | 4.29× faster |
| zeros like: dtype=bool | 8 elements | 1,350.0 | 315.0 | 4.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,600.5 | 3,400.0 | 4.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,900.0 | 3,000.0 | 4.30× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| vecdot | 3 elements | 808.0 | 187.5 | 4.31× faster |
| 3D vector addition | existing row, tuple as left operand | 855.7 | 198.4 | 4.31× faster |
| 3D vector subtraction | existing row, tuple as left operand | 841.9 | 195.2 | 4.31× faster |
| identity | 32 × 32 | 2,340.0 | 542.5 | 4.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,100.0 | 3,500.0 | 4.31× faster |
| rollaxis | 1 × 3 | 993.0 | 230.0 | 4.32× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,900.5 | 3,450.0 | 4.32× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,250.0 | 4.32× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 801.6 | 185.4 | 4.32× faster |
| full like | 3 elements | 1,001.0 | 231.5 | 4.32× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 795.4 | 183.6 | 4.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 806.9 | 185.7 | 4.35× faster |
| 3D vector subtraction | existing row, tuple as right operand | 825.6 | 189.9 | 4.35× faster |
| Output reuse: cumsum | 512 × 3, float64 | 9,835.1 | 2,260.0 | 4.35× faster |
| Output reuse: var | 512 × 3, float64 | 31,345.4 | 7,200.1 | 4.35× faster |
| Output reuse: std | 512 × 3, float64 | 32,350.5 | 7,425.1 | 4.36× faster |
| 2D vector addition | existing row, tuple as left operand | 827.8 | 189.7 | 4.36× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,590.0 | 820.0 | 4.38× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 818.3 | 186.7 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 1,300.0 | 4.38× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,300.0 | 4.38× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 832.2 | 189.7 | 4.39× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 750.5 | 4.40× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 848.1 | 192.1 | 4.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| amax | 1,024 elements | 2,007.2 | 454.3 | 4.42× faster |
| arctan2 | 1,024 elements | 15,566.7 | 3,516.8 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| 2D vector addition | existing row, tuple as right operand | 821.1 | 185.3 | 4.43× faster |
| Array method: any | 1,024 elements | 1,924.0 | 433.5 | 4.44× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,090.1 | 920.0 | 4.45× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,530.1 | 1,690.1 | 4.46× faster |
| hstack | 1,024 elements | 2,456.5 | 550.2 | 4.46× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 839.6 | 187.8 | 4.47× faster |
| Arguments: std correction | 512 × 3, float64 | 31,550.4 | 7,055.1 | 4.47× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,150.5 | 700.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,150.5 | 700.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,501.0 | 1,000.0 | 4.50× faster |
| interp.unordered | 1,024 elements | 61,526.8 | 13,659.2 | 4.50× faster |
| around | 1,024 elements | 2,025.0 | 447.5 | 4.53× faster |
| amin | 1,024 elements | 2,058.3 | 453.9 | 4.53× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,100.1 | 900.0 | 4.56× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,700.1 | 810.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,750.5 | 600.0 | 4.58× faster |
| Arguments: searchsorted right | 8 elements | 1,330.0 | 290.0 | 4.59× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,900.0 | 850.0 | 4.59× faster |
| Output reuse: sinh | 512 × 3, float64 | 18,595.2 | 4,050.1 | 4.59× faster |
| 3D vector addition | existing row, tuple as right operand | 858.0 | 186.7 | 4.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 650.0 | 4.62× faster |
| Arguments: index range | 8 × 3, float64 | 3,325.0 | 720.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| ones | 1,024 elements | 1,351.9 | 292.3 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,700.5 | 800.0 | 4.63× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,250.5 | 700.0 | 4.64× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,280.0 | 490.0 | 4.65× faster |
| repeat | 3 elements | 1,108.0 | 237.5 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 800.0 | 4.69× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,420.0 | 515.0 | 4.70× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,585.1 | 550.0 | 4.70× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 850.0 | 4.71× faster |
| round | 1,024 elements | 1,880.9 | 399.4 | 4.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,550.5 | 750.0 | 4.73× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| fabs | 1,024 elements | 1,824.5 | 384.0 | 4.75× faster |
| 2D vector cross product | pre-existing rows | 535.8 | 112.5 | 4.76× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 650.5 | 4.77× faster |
| Arguments: var dtype | 512 × 3, float64 | 33,390.4 | 7,000.1 | 4.77× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,435.1 | 720.0 | 4.77× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,960.0 | 830.0 | 4.77× faster |
| take | 3 elements | 1,286.0 | 269.5 | 4.77× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,250.0 | 1,100.0 | 4.77× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,725.1 | 780.0 | 4.78× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,750.2 | 3,060.0 | 4.82× faster |
| array | 1,024 elements | 28,714.4 | 5,956.6 | 4.82× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,900.0 | 600.5 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| deg2rad | 1,024 elements | 1,832.8 | 378.7 | 4.84× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,970.1 | 820.0 | 4.84× faster |
| radians | 1,024 elements | 1,806.2 | 372.8 | 4.84× faster |
| Arguments: std ddof | 512 × 3, float64 | 33,010.4 | 6,800.1 | 4.85× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,525.1 | 520.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,560.1 | 1,550.1 | 4.88× faster |
| Arguments: std dtype | 512 × 3, float64 | 34,540.4 | 7,080.1 | 4.88× faster |
| Arguments: var ddof | 512 × 3, float64 | 32,110.4 | 6,565.0 | 4.89× faster |
| expand dims | 1,024 elements | 2,250.0 | 459.5 | 4.90× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 4,020.1 | 820.0 | 4.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.5 | 600.0 | 4.92× faster |
| operator.matmul | 3 elements | 891.5 | 181.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.5 | 1,400.0 | 4.93× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,910.0 | 590.0 | 4.93× faster |
| zeros like: dtype=bool | 512 elements | 1,480.1 | 300.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,900.0 | 1,600.0 | 4.94× faster |
| cross | 1,024 × 3 | 30,360.4 | 6,138.7 | 4.95× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,700.0 | 950.0 | 4.95× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,050.0 | 4.95× faster |
| unique with inverse indices | 512 elements, float64, reversed | 53,350.0 | 10,700.5 | 4.99× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,840.1 | 1,770.1 | 4.99× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 900.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,500.0 | 700.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| Array method: all | 3 elements | 1,420.1 | 283.5 | 5.01× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,570.1 | 710.0 | 5.03× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 8,050.5 | 1,600.0 | 5.03× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 27,200.0 | 5,400.0 | 5.04× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,840.1 | 760.0 | 5.05× faster |
| expand dims | 3 elements | 2,336.5 | 460.5 | 5.07× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 650.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 8,150.0 | 1,600.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,900.0 | 1,550.0 | 5.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,000.0 | 5.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| inner | 3 elements | 846.0 | 165.0 | 5.13× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,150.0 | 5.13× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,600.0 | 700.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| indices | 32 × 32 | 4,436.6 | 860.5 | 5.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.5 | 1,200.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 8,300.0 | 1,600.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,800.0 | 1,500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,650.0 | 700.0 | 5.21× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,075.0 | 780.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.5 | 1,300.0 | 5.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.5 | 1,050.0 | 5.24× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 8,400.0 | 1,600.0 | 5.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,900.0 | 1,500.0 | 5.27× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,960.2 | 1,890.0 | 5.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,100.0 | 5.27× faster |
| zeros like: dtype=int | 8 elements | 1,375.0 | 260.0 | 5.29× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,350.0 | 1,200.0 | 5.29× faster |
| zeros like: dtype=int | 512 elements | 1,695.1 | 320.0 | 5.30× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,600.0 | 5,000.0 | 5.32× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,450.0 | 1,400.0 | 5.32× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| zeros like: dtype=float | 512 elements | 1,685.0 | 315.0 | 5.35× faster |
| Output reuse: mean | 512 × 3, float64 | 13,295.1 | 2,480.0 | 5.36× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,600.5 | 4,400.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| determinant | 32 × 32 | 10,463.1 | 1,942.7 | 5.39× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,135.1 | 1,510.0 | 5.39× faster |
| outer | 3 elements | 1,994.5 | 367.5 | 5.43× faster |
| broadcast to | 1,024 elements | 3,408.5 | 627.5 | 5.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,100.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,100.0 | 1,300.0 | 5.46× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,515.1 | 460.0 | 5.47× faster |
| Arguments: unique equal nan | 512 elements | 15,645.2 | 2,860.1 | 5.47× faster |
| linalg.det | 32 × 32 | 10,470.0 | 1,909.6 | 5.48× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 34,800.4 | 6,345.1 | 5.48× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,895.0 | 890.0 | 5.50× faster |
| zeros like: dtype=float | 8 elements | 1,380.0 | 250.0 | 5.52× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,590.0 | 650.0 | 5.52× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,200.0 | 1,300.0 | 5.54× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 900.0 | 5.56× faster |
| broadcast to | 3 elements | 3,467.0 | 622.5 | 5.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.5 | 950.0 | 5.58× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,000.0 | 5.60× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,850.0 | 330.0 | 5.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 7,300.0 | 1,300.0 | 5.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,100.0 | 5.64× faster |
| clip | 1,024 elements | 3,098.0 | 549.1 | 5.64× faster |
| meshgrid | two 32-element vectors | 19,841.8 | 3,505.0 | 5.66× faster |
| ones like | 1,024 elements | 1,744.0 | 308.0 | 5.66× faster |
| unique: return index | 512 elements | 20,470.3 | 3,580.1 | 5.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,100.0 | 5.73× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,805.1 | 1,700.0 | 5.77× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,366.0 | 12,890.2 | 5.77× faster |
| Output reuse: ptp | 512 × 3, float64 | 38,210.5 | 6,525.1 | 5.86× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,350.0 | 230.0 | 5.87× faster |
| Array method: mean | 1,024 elements | 3,492.5 | 593.5 | 5.88× faster |
| 2D vector dot product | pre-existing rows | 635.1 | 107.9 | 5.89× faster |
| 3D vector dot product | pre-existing rows | 638.5 | 107.6 | 5.93× faster |
| linspace: dtype=int64 | 512 samples | 9,290.1 | 1,565.1 | 5.94× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,790.0 | 300.0 | 5.97× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 71,480.9 | 11,945.2 | 5.98× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 600.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| in-place left shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,570.1 | 1,260.0 | 6.01× faster |
| argwhere | 1,024 elements | 6,481.7 | 1,076.2 | 6.02× faster |
| ravel multi index | 1,024 elements | 5,227.6 | 863.0 | 6.06× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,820.1 | 300.0 | 6.07× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,710.1 | 940.0 | 6.07× faster |
| 2D vector squared length | pre-existing rows | 687.4 | 113.1 | 6.08× faster |
| dot | 3 elements | 654.8 | 107.5 | 6.09× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 64,375.9 | 10,560.2 | 6.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| isneginf | 3 elements | 1,448.5 | 236.5 | 6.12× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 64,765.8 | 10,555.2 | 6.14× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,770.0 | 610.0 | 6.18× faster |
| 3D vector squared length | pre-existing rows | 700.0 | 113.2 | 6.18× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,900.0 | 3,700.0 | 6.19× faster |
| ptp | 3 elements | 2,251.0 | 363.5 | 6.19× faster |
| unique: return counts | 512 elements | 22,715.3 | 3,665.1 | 6.20× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,800.0 | 290.1 | 6.20× faster |
| Array protocol: contains | 1,024 int64 elements | 2,340.9 | 367.8 | 6.36× faster |
| argmin | 3 elements | 1,440.0 | 223.0 | 6.46× faster |
| sum | 1,024 elements | 2,219.0 | 340.0 | 6.53× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| ones | 3 elements | 989.5 | 149.9 | 6.60× faster |
| Output reuse: amax | 8 × 3, float64 | 2,445.0 | 370.1 | 6.61× faster |
| squared length | 3 elements | 712.3 | 107.4 | 6.63× faster |
| random.uniform | 3 elements | 2,425.0 | 365.5 | 6.63× faster |
| Output reuse: prod | 8 × 3, float64 | 2,210.0 | 330.0 | 6.70× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,680.0 | 250.0 | 6.72× faster |
| Arguments: interp period | 8 elements | 10,995.1 | 1,635.0 | 6.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 12,800.5 | 1,900.0 | 6.74× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,470.2 | 1,250.0 | 6.78× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 6,040.0 | 890.0 | 6.79× faster |
| Output reuse: nansum | 512 × 3, float64 | 15,280.2 | 2,250.0 | 6.79× faster |
| argmax | 3 elements | 1,518.5 | 222.5 | 6.82× faster |
| linspace: dtype=float64 | 512 samples | 7,660.1 | 1,120.0 | 6.84× faster |
| meshgrid | two 3-element vectors | 17,995.2 | 2,627.5 | 6.85× faster |
| Array method: mean | 3 elements | 2,972.0 | 432.5 | 6.87× faster |
| hstack | 3 elements | 1,755.0 | 254.8 | 6.89× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 450.0 | 6.89× faster |
| Output reuse: amax | 512 × 3, float64 | 19,835.2 | 2,860.0 | 6.94× faster |
| ones like | 3 elements | 1,403.0 | 202.0 | 6.95× faster |
| argsort | 3 elements, non-monotonic | 1,664.5 | 239.0 | 6.96× faster |
| around | 3 elements | 1,558.5 | 223.0 | 6.99× faster |
| searchsorted | 3 elements | 1,304.0 | 186.5 | 6.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,800.0 | 400.0 | 7.00× faster |
| Output reuse: sum | 8 × 3, float64 | 2,310.0 | 330.0 | 7.00× faster |
| linspace: dtype=bool | 512 samples | 8,610.1 | 1,225.0 | 7.03× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,655.1 | 1,080.0 | 7.09× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,000.0 | 700.0 | 7.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,000.0 | 700.0 | 7.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 5,000.5 | 700.0 | 7.14× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 7,035.1 | 980.0 | 7.18× faster |
| Output reuse: nanmin | 512 × 3, float64 | 21,225.2 | 2,950.1 | 7.19× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,720.1 | 790.0 | 7.24× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,480.0 | 340.0 | 7.29× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,650.0 | 500.0 | 7.30× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 4,465.0 | 610.0 | 7.32× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 450.0 | 7.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 450.0 | 7.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| mean method: out | 8 × 4 × 3, float64 | 6,105.0 | 820.0 | 7.45× faster |
| Output reuse: nanmax | 512 × 3, float64 | 21,345.3 | 2,860.0 | 7.46× faster |
| isclose | 1,024 elements | 28,671.9 | 3,838.5 | 7.47× faster |
| interp.periodic | 3 elements | 12,251.2 | 1,639.0 | 7.47× faster |
| zeros like | 1,024 elements | 1,529.3 | 204.5 | 7.48× faster |
| zeros like | 3 elements | 1,148.8 | 153.6 | 7.48× faster |
| Output reuse: amin | 512 × 3, float64 | 19,870.3 | 2,650.1 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: all | 8 × 3, float64 | 2,330.0 | 310.0 | 7.52× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,220.0 | 295.0 | 7.53× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,400.0 | 1,900.0 | 7.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,650.5 | 1,800.0 | 7.58× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,225.0 | 820.1 | 7.59× faster |
| Output reuse: prod | 512 × 3, float64 | 9,330.2 | 1,220.0 | 7.65× faster |
| Output reuse: amin | 8 × 3, float64 | 2,490.1 | 325.0 | 7.66× faster |
| round | 3 elements | 1,318.1 | 171.8 | 7.67× faster |
| Array protocol: repr | 1,024 int64 elements | 45,629.2 | 5,925.3 | 7.70× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: any | 8 × 3, float64 | 2,410.0 | 310.0 | 7.77× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,975.2 | 1,525.0 | 7.85× faster |
| diagflat | 32 elements | 5,101.6 | 647.5 | 7.88× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,000.0 | 500.0 | 8.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,650.5 | 1,700.0 | 8.03× faster |
| linspace: endpoint=False | 512 samples | 6,350.1 | 770.0 | 8.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,460.1 | 780.0 | 8.28× faster |
| prod | 3 elements | 1,667.5 | 201.0 | 8.30× faster |
| Arguments: clip aliases | 8 × 3, float64 | 3,240.0 | 390.0 | 8.31× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,170.0 | 260.0 | 8.35× faster |
| linspace | 1,024 elements | 6,767.0 | 810.2 | 8.35× faster |
| indices | 2 × 2 | 3,125.0 | 374.0 | 8.36× faster |
| cumsum | 3 elements | 1,772.0 | 205.5 | 8.62× faster |
| linspace: dtype=int64 | 8 samples | 7,825.1 | 900.0 | 8.69× faster |
| linspace: retstep=True | 512 samples | 7,110.1 | 810.0 | 8.78× faster |
| unique: return index | 8 elements | 6,595.1 | 750.0 | 8.79× faster |
| diagflat | 3 elements | 4,513.1 | 512.0 | 8.81× faster |
| isposinf | 3 elements | 1,782.0 | 200.5 | 8.89× faster |
| std | 1,024 elements | 13,841.2 | 1,549.5 | 8.93× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,675.0 | 410.0 | 8.96× faster |
| Arguments: sort descending | 8 × 3, float64 | 4,140.0 | 460.0 | 9.00× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,340.0 | 260.0 | 9.00× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,340.1 | 260.0 | 9.00× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,200.0 | 670.0 | 9.25× faster |
| 3D vector squared distance | pre-existing rows | 1,179.9 | 127.5 | 9.25× faster |
| clip | 3 elements | 2,422.2 | 261.4 | 9.27× faster |
| 2D vector squared distance | pre-existing rows | 1,186.9 | 126.9 | 9.35× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,925.2 | 1,060.0 | 9.36× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,400.0 | 1,500.0 | 9.60× faster |
| mean | 1,024 elements | 3,807.6 | 396.5 | 9.60× faster |
| any | 3 elements | 2,330.0 | 241.5 | 9.65× faster |
| unique with inverse indices | 512 elements, int64, reversed | 33,800.5 | 3,500.0 | 9.66× faster |
| linspace: array endpoints, axis=1 | 512 samples | 39,340.5 | 4,070.1 | 9.67× faster |
| nansum | 1,024 elements, finite/NaN | 8,453.1 | 868.5 | 9.73× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,535.1 | 360.0 | 9.82× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,655.1 | 270.0 | 9.83× faster |
| linspace: endpoint=False | 8 samples | 5,170.0 | 520.0 | 9.94× faster |
| squared distance | 3 elements | 1,175.1 | 117.0 | 10.04× faster |
| determinant | 3 × 3 | 3,091.9 | 302.4 | 10.22× faster |
| Arguments: unique options | 512 elements | 37,590.5 | 3,670.1 | 10.24× faster |
| amax | 3 elements | 1,712.3 | 166.3 | 10.30× faster |
| linalg.det | 3 × 3 | 3,136.1 | 304.4 | 10.30× faster |
| unique: return index, return counts, return inverse | 512 elements | 44,845.6 | 4,335.0 | 10.35× faster |
| tile | 1,024 elements | 4,935.6 | 476.0 | 10.37× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,080.1 | 200.0 | 10.40× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 66,705.8 | 6,395.1 | 10.43× faster |
| amin | 3 elements | 1,725.0 | 165.1 | 10.45× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,935.0 | 280.0 | 10.48× faster |
| cumprod | 3 elements | 1,969.4 | 187.6 | 10.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 13,700.0 | 1,300.0 | 10.54× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 29,700.5 | 2,800.0 | 10.61× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 70,520.9 | 6,590.1 | 10.70× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 69,765.9 | 6,515.1 | 10.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 66,135.8 | 6,160.1 | 10.74× faster |
| linspace: dtype=float64 | 8 samples | 6,780.1 | 630.0 | 10.76× faster |
| Output reuse: all | 512 × 3, float64 | 9,155.1 | 850.0 | 10.77× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 70,610.9 | 6,535.1 | 10.80× faster |
| sum | 3 elements | 1,828.2 | 168.6 | 10.84× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 67,765.9 | 6,210.0 | 10.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,400.5 | 1,300.0 | 11.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,790.9 | 5,840.1 | 11.09× faster |
| any | 1,024 elements | 2,744.5 | 243.0 | 11.29× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 67,060.9 | 5,900.1 | 11.37× faster |
| linspace: retstep=True | 8 samples | 6,145.1 | 540.0 | 11.38× faster |
| linspace: dtype=bool | 8 samples | 7,415.1 | 650.0 | 11.41× faster |
| Output reuse: any | 512 × 3, float64 | 8,470.1 | 720.0 | 11.76× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 26,110.4 | 2,190.0 | 11.92× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,490.0 | 290.0 | 12.03× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 26,440.4 | 2,195.1 | 12.05× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 5,210.0 | 430.0 | 12.12× faster |
| 3D vector length (norm) | pre-existing rows | 1,537.1 | 126.8 | 12.12× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 31,275.4 | 2,550.1 | 12.26× faster |
| unravel index | 1,024 elements | 15,293.7 | 1,242.5 | 12.31× faster |
| 3D vector normalization | pre-existing rows | 2,543.3 | 205.7 | 12.36× faster |
| linalg.norm | 3 elements | 1,525.6 | 122.3 | 12.47× faster |
| 2D vector length (norm) | pre-existing rows | 1,527.4 | 122.3 | 12.49× faster |
| 3D vector distance | pre-existing rows | 2,126.3 | 168.6 | 12.61× faster |
| vector norm: ord=3, axis=0 | 8 elements | 5,365.1 | 425.0 | 12.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,050.5 | 1,100.0 | 12.77× faster |
| distance | 3 elements | 2,155.1 | 168.7 | 12.77× faster |
| 2D vector distance | pre-existing rows | 2,138.4 | 167.2 | 12.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,200.0 | 1,100.0 | 12.91× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,200.0 | 1,100.0 | 12.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,501.0 | 1,200.0 | 12.92× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,300.5 | 1,100.0 | 13.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,700.5 | 1,100.0 | 13.36× faster |
| Output reuse: mean | 8 × 3, float64 | 5,135.1 | 380.0 | 13.51× faster |
| mean function: out | 8 × 4 × 3, float64 | 9,865.1 | 730.0 | 13.51× faster |
| all | 3 elements | 2,330.7 | 170.1 | 13.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,200.0 | 1,100.0 | 13.82× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,035.0 | 290.1 | 13.91× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 7,100.0 | 500.0 | 14.20× faster |
| argwhere | 3 elements | 3,041.7 | 210.4 | 14.46× faster |
| nansum | 3 elements, finite/NaN | 4,830.1 | 332.5 | 14.53× faster |
| allclose | 1,024 elements | 32,975.9 | 2,268.5 | 14.54× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,710.0 | 250.0 | 14.84× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 24,375.3 | 1,630.1 | 14.95× faster |
| normalize | 3 elements | 2,382.7 | 156.6 | 15.22× faster |
| roll | 3 elements | 9,213.6 | 604.5 | 15.24× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,500.5 | 1,000.0 | 15.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| 2D vector normalization | pre-existing rows | 2,498.1 | 157.6 | 15.85× faster |
| mean | 3 elements | 3,683.6 | 228.0 | 16.16× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,440.0 | 270.0 | 16.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,300.0 | 800.0 | 16.62× faster |
| Output reuse: var | 8 × 3, float64 | 11,175.1 | 670.1 | 16.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,450.5 | 800.0 | 16.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,500.5 | 800.0 | 16.88× faster |
| tile | 3 elements | 4,379.1 | 258.0 | 16.97× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,650.0 | 800.0 | 17.06× faster |
| linspace | 3 elements | 5,455.2 | 310.5 | 17.57× faster |
| nanmax | 3 elements, finite/NaN | 3,530.1 | 200.0 | 17.65× faster |
| Array protocol: contains | 3 int64 elements | 1,822.0 | 103.0 | 17.69× faster |
| nanmin | 3 elements, finite/NaN | 3,604.5 | 201.5 | 17.89× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 376,209.9 | 20,920.3 | 17.98× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,950.1 | 330.1 | 18.03× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,500.5 | 800.0 | 18.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,500.5 | 800.0 | 18.13× faster |
| Output reuse: std | 8 × 3, float64 | 11,795.2 | 650.1 | 18.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,800.0 | 800.0 | 18.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,900.0 | 800.0 | 18.62× faster |
| roll | 1,024 elements | 12,812.2 | 675.0 | 18.98× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,525.1 | 570.0 | 20.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,350.0 | 600.0 | 20.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,700.0 | 600.0 | 21.17× faster |
| unique: return counts | 8 elements | 13,565.2 | 640.0 | 21.20× faster |
| unique: axis=0, return index | 512 × 2 | 278,108.6 | 12,625.2 | 22.03× faster |
| random.randint | 3 elements | 8,796.1 | 397.5 | 22.13× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,300.0 | 600.0 | 22.17× faster |
| mean method: out | 512 × 4 × 3, float64 | 67,925.9 | 3,045.1 | 22.31× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,925.1 | 530.0 | 22.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,550.5 | 600.0 | 22.58× faster |
| mean function: out | 512 × 4 × 3, float64 | 66,495.9 | 2,930.0 | 22.69× faster |
| linspace: array endpoints, axis=1 | 8 samples | 23,150.3 | 1,010.0 | 22.92× faster |
| Arguments: var correction | 8 × 3, float64 | 12,360.2 | 530.0 | 23.32× faster |
| Arguments: unique equal nan | 8 elements | 12,260.2 | 520.0 | 23.58× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 273,073.6 | 11,565.2 | 23.61× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,600.0 | 700.0 | 23.71× faster |
| unique | 3 elements | 8,700.0 | 355.1 | 24.50× faster |
| unique with inverse indices | 8 elements, int64, reversed | 17,150.5 | 700.0 | 24.50× faster |
| Arguments: var dtype | 8 × 3, float64 | 12,515.1 | 510.0 | 24.54× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 65,680.8 | 2,670.0 | 24.60× faster |
| unique: axis=0, return counts | 512 × 2 | 265,433.5 | 10,765.1 | 24.66× faster |
| Arguments: std correction | 8 × 3, float64 | 13,155.2 | 520.0 | 25.30× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,250.5 | 600.0 | 25.42× faster |
| Arguments: unique options | 8 elements | 21,810.3 | 850.0 | 25.66× faster |
| Arguments: std dtype | 8 × 3, float64 | 13,120.1 | 500.1 | 26.23× faster |
| unique: return index, return counts, return inverse | 8 elements | 26,435.3 | 980.0 | 26.97× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,550.5 | 600.0 | 27.58× faster |
| sum function: out | 512 × 4 × 3, float64 | 63,225.8 | 2,140.1 | 29.54× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 63,535.8 | 2,110.0 | 30.11× faster |
| sum method: out | 512 × 4 × 3, float64 | 61,640.8 | 1,900.1 | 32.44× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 112,361.5 | 3,270.0 | 34.36× faster |
| isclose | 3 elements | 23,064.8 | 660.0 | 34.95× faster |
| std | 3 elements | 11,745.7 | 325.5 | 36.09× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 81,371.1 | 2,130.1 | 38.20× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 57,145.8 | 1,000.0 | 57.15× faster |
| unique: axis=0, return index | 8 × 2 | 59,520.8 | 860.0 | 69.21× faster |
| unique: axis=0, return counts | 8 × 2 | 62,330.8 | 880.0 | 70.83× faster |
| allclose | 3 elements | 29,323.9 | 399.5 | 73.40× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 68,725.9 | 920.0 | 74.70× faster |
| 3D vector cross product | pre-existing rows | 22,223.3 | 163.8 | 135.67× faster |
| cross | 3 elements | 22,360.3 | 163.1 | 137.10× faster |
| Array protocol: repr | 3 int64 elements | 32,635.4 | 175.9 | 185.53× faster |
| coplanar | 4 points | 42,264.1 | 86.0 | 491.44× faster |
| coplanar | 1,024 points | 1,464,950.9 | 1,640.0 | 893.26× faster |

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

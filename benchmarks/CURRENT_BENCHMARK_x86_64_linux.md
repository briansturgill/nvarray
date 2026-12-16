# nvarray full benchmark (x86_64, linux)

**2026-12-16 01:12 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1961/1997**
Median nvarray vs NumPy: **2.73× faster** · Average nvarray vs NumPy: **4.66× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| integer divmod **NumPy wins** | 1,024 elements, int64 | 10,271.3 | 13,830.5 | 1.35× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 10,341.4 | 13,858.1 | 1.34× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 597.9 | 668.1 | 1.12× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 501.3 | 556.2 | 1.11× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 63,286.0 | 69,869.2 | 1.10× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,400.4 | 1,538.8 | 1.10× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,263.5 | 18,950.5 | 1.10× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,305.0 | 18,951.0 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 26,470.0 | 28,820.5 | 1.09× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 500.8 | 544.0 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,225.5 | 28,399.0 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,157.5 | 18,570.0 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 20,051.0 | 21,613.0 | 1.08× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 621.1 | 666.5 | 1.07× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 20,045.5 | 21,446.5 | 1.07× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,227.5 | 29,070.0 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,178.5 | 18,322.5 | 1.07× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,503.5 | 68,025.9 | 1.05× slower |
| unique **NumPy wins** | 1,024 elements | 10,551.6 | 11,123.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 82.0 | 86.4 | 1.05× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,181.0 | 19,087.5 | 1.05× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,200.5 | 19,065.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.3 | 86.9 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 82.7 | 85.9 | 1.04× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 634.5 | 658.4 | 1.04× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,608.0 | 28,615.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.1 | 86.0 | 1.03× slower |
| vecdot **NumPy wins** | 1,024 elements | 827.8 | 854.4 | 1.03× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,807.5 | 18,348.0 | 1.03× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 509.3 | 519.6 | 1.02× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,443.0 | 18,733.5 | 1.02× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,557.0 | 18,767.5 | 1.01× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 662.5 | 668.3 | 1.01× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 4,254.5 | 4,289.5 | 1.01× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,403.1 | 1,414.1 | 1.01× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 667.4 | 668.0 | 1.00× slower |
| integer operator.not equal | 1,024 elements, int64 | 657.7 | 657.1 | 1.00× faster |
| integer less equal | 1,024 elements, int64 | 671.7 | 667.8 | 1.01× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 70,310.8 | 69,868.8 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 47.1 | 46.8 | 1.01× faster |
| integer greater equal | 1,024 elements, int64 | 671.8 | 667.4 | 1.01× faster |
| Output reuse: log2 | 8 × 3, float64 | 536.8 | 529.8 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 47.5 | 46.8 | 1.01× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,353.2 | 68,046.3 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,615.9 | 22,139.2 | 1.02× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,348.8 | 2,296.4 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 25,045.4 | 24,460.1 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,404.0 | 27,520.5 | 1.03× faster |
| Output reuse: arcsin | 8 × 3, float64 | 540.5 | 522.1 | 1.04× faster |
| pow | 1,024 elements | 16,921.1 | 16,336.1 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,956.8 | 60,555.7 | 1.04× faster |
| fmin.different | 1,024 elements | 696.7 | 669.3 | 1.04× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,459.4 | 8,118.3 | 1.04× faster |
| Output reuse: expm1 | 8 × 3, float64 | 546.5 | 523.2 | 1.04× faster |
| integer remainder | 1,024 elements, int64 | 8,491.8 | 8,124.8 | 1.05× faster |
| integer mod | 1,024 elements, int64 | 8,499.5 | 8,120.1 | 1.05× faster |
| Output reuse: log1p | 8 × 3, float64 | 567.6 | 541.8 | 1.05× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,906.2 | 3,727.9 | 1.05× faster |
| divmod | 1,024 elements | 10,322.6 | 9,836.8 | 1.05× faster |
| power | 1,024 elements | 17,154.1 | 16,336.8 | 1.05× faster |
| fmin | 1,024 elements | 748.9 | 712.7 | 1.05× faster |
| linalg.norm | 1,024 elements | 1,158.8 | 1,101.1 | 1.05× faster |
| pow | 3 elements | 415.0 | 392.5 | 1.06× faster |
| Output reuse: trunc | 512 × 3, float64 | 764.5 | 721.4 | 1.06× faster |
| integer operator.less | 1,024 elements, int64 | 700.8 | 658.8 | 1.06× faster |
| integer operator.greater | 1,024 elements, int64 | 701.4 | 657.5 | 1.07× faster |
| trunc | 1,024 elements | 633.0 | 590.1 | 1.07× faster |
| in-place mod | 1,024 elements | 9,014.5 | 8,403.5 | 1.07× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,439.4 | 65,627.3 | 1.07× faster |
| integer operator.less equal | 1,024 elements, int64 | 706.3 | 657.7 | 1.07× faster |
| power | 3 elements | 416.6 | 387.6 | 1.07× faster |
| Output reuse: isnan | 512 × 3, float64 | 630.8 | 586.7 | 1.08× faster |
| integer operator.greater equal | 1,024 elements, int64 | 709.1 | 658.8 | 1.08× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,176.5 | 3,875.0 | 1.08× faster |
| normalize | 1,024 elements | 2,685.2 | 2,473.0 | 1.09× faster |
| Array method: tobytes | 1,024 elements | 214.2 | 197.1 | 1.09× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,758.0 | 19,985.0 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 285.1 | 260.6 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,732.6 | 2,485.1 | 1.10× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,311.6 | 2,087.6 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.6 | 126.8 | 1.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,917.5 | 8,024.5 | 1.11× faster |
| mod | 3 elements | 388.9 | 348.6 | 1.12× faster |
| Output reuse: log10 | 8 × 3, float64 | 591.2 | 527.8 | 1.12× faster |
| mod | 1,024 elements | 8,105.7 | 7,228.8 | 1.12× faster |
| remainder | 3 elements | 388.6 | 346.4 | 1.12× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,822.0 | 15,867.8 | 1.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,812.0 | 7,830.0 | 1.13× faster |
| Output reuse: signbit | 512 × 3, float64 | 600.7 | 532.7 | 1.13× faster |
| Array method: tolist | 1,024 elements | 14,175.9 | 12,564.1 | 1.13× faster |
| Array method: transpose | 3 elements | 238.8 | 211.5 | 1.13× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 885.5 | 782.5 | 1.13× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,394.0 | 3,870.5 | 1.14× faster |
| floor divide | 1,024 elements | 9,024.5 | 7,948.5 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.7 | 121.2 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 139.0 | 122.2 | 1.14× faster |
| Array method: tolist | 3 elements | 128.7 | 112.6 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 138.0 | 120.4 | 1.15× faster |
| Output reuse: degrees | 8 × 3, float64 | 397.0 | 346.1 | 1.15× faster |
| remainder | 1,024 elements | 8,294.3 | 7,230.8 | 1.15× faster |
| logical and | 1,024 elements | 1,607.5 | 1,390.4 | 1.16× faster |
| fmax | 1,024 elements | 740.6 | 640.5 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 140.8 | 121.5 | 1.16× faster |
| around.decimals | 1,024 elements | 3,600.4 | 3,092.5 | 1.16× faster |
| Array method: transpose | 1,024 elements | 247.3 | 211.6 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.1 | 149.8 | 1.17× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,585.6 | 1,351.4 | 1.17× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 885.5 | 752.5 | 1.18× faster |
| round.decimals | 1,024 elements | 3,641.3 | 3,090.3 | 1.18× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,626.2 | 2,222.0 | 1.18× faster |
| trunc | 3 elements | 373.1 | 314.1 | 1.19× faster |
| bincount | 1,024 elements | 1,345.5 | 1,129.3 | 1.19× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 780.7 | 645.8 | 1.21× faster |
| Output reuse: negative | 512 × 3, float64 | 669.2 | 550.6 | 1.22× faster |
| floor divide | 3 elements | 392.4 | 322.7 | 1.22× faster |
| Array method: tobytes | 3 elements | 107.4 | 88.3 | 1.22× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,181.0 | 1,791.7 | 1.22× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,124.5 | 5,027.0 | 1.22× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,410.1 | 1,154.9 | 1.22× faster |
| maximum | 1,024 elements | 699.7 | 572.0 | 1.22× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,235.5 | 5,087.0 | 1.23× faster |
| logical xor | 1,024 elements | 1,602.9 | 1,303.5 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,931.5 | 3,197.0 | 1.23× faster |
| isnan | 1,024 elements | 564.5 | 457.5 | 1.23× faster |
| minimum | 1,024 elements | 704.7 | 571.0 | 1.23× faster |
| square | 3 elements | 371.8 | 299.8 | 1.24× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,432.2 | 52,305.0 | 1.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,896.5 | 3,114.5 | 1.25× faster |
| Output reuse: trunc | 8 × 3, float64 | 388.3 | 309.6 | 1.25× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 510.6 | 407.0 | 1.25× faster |
| Output reuse: square | 8 × 3, float64 | 388.1 | 309.1 | 1.26× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,082.0 | 861.0 | 1.26× faster |
| multiply | 1,024 elements | 748.8 | 595.7 | 1.26× faster |
| Arguments: bincount weights | 512 elements | 1,049.8 | 834.5 | 1.26× faster |
| Output reuse: square | 512 × 3, float64 | 762.8 | 599.5 | 1.27× faster |
| Output reuse: sign | 512 × 3, float64 | 1,618.2 | 1,269.7 | 1.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,893.5 | 3,051.5 | 1.28× faster |
| square | 1,024 elements | 619.9 | 485.5 | 1.28× faster |
| Output reuse: rint | 512 × 3, float64 | 748.2 | 585.5 | 1.28× faster |
| Array method: astype | 1,024 elements | 822.9 | 643.2 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,548.7 | 9,802.3 | 1.28× faster |
| count nonzero | 1,024 elements | 782.5 | 610.1 | 1.28× faster |
| logical not | 1,024 elements | 1,070.1 | 834.3 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,903.8 | 45,864.3 | 1.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,038.0 | 3,140.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,683.5 | 9,830.1 | 1.29× faster |
| Output reuse: floor | 512 × 3, float64 | 767.5 | 590.3 | 1.30× faster |
| add | 1,024 elements | 748.0 | 572.9 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,593.3 | 9,626.9 | 1.31× faster |
| Output reuse: ceil | 512 × 3, float64 | 769.3 | 585.4 | 1.31× faster |
| Output reuse: invert | 512 × 3, int64 | 715.9 | 544.1 | 1.32× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,269.4 | 2,483.3 | 1.32× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,276.2 | 966.7 | 1.32× faster |
| bitwise and | 1,024 elements | 727.4 | 545.3 | 1.33× faster |
| Array method: reshape | 1,024 elements | 209.4 | 156.8 | 1.34× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,219.5 | 3,156.5 | 1.34× faster |
| divide | 1,024 elements | 970.6 | 725.8 | 1.34× faster |
| Output reuse: round | 512 × 3, float64 | 1,407.6 | 1,049.8 | 1.34× faster |
| signbit | 1,024 elements | 540.9 | 401.9 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,878.5 | 6,594.5 | 1.35× faster |
| Output reuse: sinh | 8 × 3, float64 | 703.1 | 521.6 | 1.35× faster |
| Arguments: take clip | 512 × 3, float64 | 2,493.5 | 1,849.5 | 1.35× faster |
| Output reuse: divide | 512 × 3, float64 | 1,449.2 | 1,073.7 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.9 | 116.2 | 1.35× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,249.0 | 3,872.5 | 1.36× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,280.5 | 3,877.0 | 1.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,178.5 | 15,530.5 | 1.36× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 936.5 | 686.5 | 1.36× faster |
| true divide | 1,024 elements | 988.8 | 724.5 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,727.0 | 6,391.0 | 1.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,730.5 | 1,264.5 | 1.37× faster |
| Arguments: astype copy | 512 × 3, float64 | 161.1 | 117.7 | 1.37× faster |
| Output reuse: cos | 8 × 3, float64 | 522.9 | 381.5 | 1.37× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,466.2 | 1,794.8 | 1.37× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 990.5 | 720.0 | 1.38× faster |
| Arguments: astype dtype | 8 × 3, float64 | 374.7 | 272.2 | 1.38× faster |
| sqrt | 1,024 elements | 1,174.4 | 852.9 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,854.5 | 6,422.5 | 1.38× faster |
| hypot | 1,024 elements | 9,168.3 | 6,621.0 | 1.38× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,420.3 | 1,025.4 | 1.39× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,902.0 | 4,259.0 | 1.39× faster |
| isfinite | 1,024 elements | 603.3 | 433.6 | 1.39× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,939.5 | 4,257.5 | 1.40× faster |
| Output reuse: arccos | 8 × 3, float64 | 544.5 | 389.9 | 1.40× faster |
| integer negative | 1,024 elements, int64 | 535.2 | 383.0 | 1.40× faster |
| integer absolute | 1,024 elements, int64 | 622.0 | 444.8 | 1.40× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 945.5 | 674.5 | 1.40× faster |
| integer abs | 1,024 elements, int64 | 621.0 | 443.0 | 1.40× faster |
| squeeze | 1 × 3 | 280.8 | 200.3 | 1.40× faster |
| Output reuse: add | 512 × 3, float64 | 975.2 | 695.5 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,970.5 | 2,829.0 | 1.40× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,899.7 | 1,352.8 | 1.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,435.5 | 3,155.5 | 1.41× faster |
| sign | 1,024 elements | 1,196.7 | 849.7 | 1.41× faster |
| Output reuse: floor divide | 8 × 3, float64 | 835.1 | 591.0 | 1.41× faster |
| integer floor divide | 1,024 elements, int64 | 8,333.3 | 5,880.1 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,914.0 | 2,758.5 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,757.0 | 2,646.5 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,843.5 | 16,046.5 | 1.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,973.5 | 15,415.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 971.0 | 681.0 | 1.43× faster |
| subtract | 1,024 elements | 813.5 | 570.4 | 1.43× faster |
| integer minimum | 1,024 elements, int64 | 794.3 | 556.7 | 1.43× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 526.3 | 368.6 | 1.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,092.0 | 6,363.0 | 1.43× faster |
| floor | 1,024 elements | 607.0 | 424.1 | 1.43× faster |
| Array method: ravel | 3 elements | 139.7 | 97.6 | 1.43× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,212.5 | 847.1 | 1.43× faster |
| rint | 1,024 elements | 645.1 | 450.6 | 1.43× faster |
| Output reuse: tan | 8 × 3, float64 | 547.1 | 382.1 | 1.43× faster |
| operator.floordiv | 1,024 elements | 8,396.5 | 5,862.4 | 1.43× faster |
| frombuffer.writable | 1,024 elements | 239.8 | 166.5 | 1.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,743.5 | 2,598.5 | 1.44× faster |
| Output reuse: sin | 8 × 3, float64 | 546.6 | 378.8 | 1.44× faster |
| Output reuse: isinf | 512 × 3, float64 | 663.8 | 459.6 | 1.44× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,457.5 | 6,536.0 | 1.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,900.5 | 15,824.0 | 1.45× faster |
| Array method: prod | 1,024 elements | 1,726.7 | 1,193.0 | 1.45× faster |
| fromiter | 1,024 elements | 19,829.2 | 13,672.7 | 1.45× faster |
| Array method: ravel | 1,024 elements | 141.3 | 97.2 | 1.45× faster |
| frombuffer.writable | 3 elements | 241.9 | 166.3 | 1.45× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 780.1 | 536.2 | 1.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,306.0 | 6,396.0 | 1.45× faster |
| float64 | scalar 3 | 131.8 | 90.5 | 1.46× faster |
| float64 | scalar 1,024 | 131.9 | 90.5 | 1.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,985.5 | 2,733.0 | 1.46× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,696.0 | 1,158.5 | 1.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,116.0 | 2,810.0 | 1.46× faster |
| Arguments: fromiter count | 512 Python integers | 10,315.2 | 7,041.8 | 1.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,783.0 | 2,579.0 | 1.47× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,833.8 | 3,286.5 | 1.47× faster |
| Output reuse: power | 8 × 3, float64 | 1,026.0 | 696.3 | 1.47× faster |
| iterable | 3 elements | 124.5 | 84.3 | 1.48× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,105.0 | 747.0 | 1.48× faster |
| iterable | 1,024 elements | 123.9 | 83.7 | 1.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,367.5 | 2,948.0 | 1.48× faster |
| sqrt out | 512 elements | 782.3 | 527.5 | 1.48× faster |
| ceil | 1,024 elements | 620.1 | 417.9 | 1.48× faster |
| Output reuse: isfinite | 512 × 3, float64 | 685.3 | 460.5 | 1.49× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,225.0 | 16,869.4 | 1.50× faster |
| Array method: reshape | 3 elements | 208.8 | 139.5 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,979.0 | 3,315.5 | 1.50× faster |
| atleast 1d | 1,024 elements | 243.6 | 161.7 | 1.51× faster |
| integer multiply | 1,024 elements, int64 | 804.6 | 533.1 | 1.51× faster |
| integer maximum | 1,024 elements, int64 | 766.3 | 507.3 | 1.51× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,559.5 | 16,912.2 | 1.51× faster |
| atleast 1d | 3 elements | 246.0 | 162.3 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,347.0 | 14,078.5 | 1.52× faster |
| integer add | 1,024 elements, int64 | 670.4 | 441.6 | 1.52× faster |
| integer operator.absolute | 1,024 elements, int64 | 664.4 | 437.3 | 1.52× faster |
| Arguments: take clip | 8 × 3, float64 | 992.9 | 651.6 | 1.52× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,129.7 | 17,121.5 | 1.53× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,136.4 | 744.4 | 1.53× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,306.9 | 3,471.4 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,442.0 | 14,640.0 | 1.53× faster |
| frombuffer | 3 elements | 251.2 | 163.6 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,761.0 | 3,100.5 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,620.0 | 14,069.5 | 1.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,788.5 | 3,112.5 | 1.54× faster |
| indices | 32 × 32 | 3,054.3 | 1,982.8 | 1.54× faster |
| integer operator.negative | 1,024 elements, int64 | 580.5 | 376.8 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,695.5 | 3,047.5 | 1.54× faster |
| Output reuse: remainder | 8 × 3, float64 | 799.1 | 517.3 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,301.5 | 11,178.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,358.5 | 2,169.0 | 1.55× faster |
| zeros | 1,024 elements | 287.5 | 185.5 | 1.55× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,610.2 | 1,038.5 | 1.55× faster |
| frombuffer | 1,024 elements | 254.0 | 163.7 | 1.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,890.0 | 3,141.0 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,820.5 | 1,169.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,685.0 | 14,554.5 | 1.56× faster |
| in-place floor divide | 1,024 elements | 1,947.5 | 1,249.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,645.0 | 1,053.5 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 466.0 | 298.2 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,018.5 | 3,211.0 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,485.5 | 2,868.5 | 1.56× faster |
| integer true divide | 1,024 elements, int64 | 2,436.4 | 1,557.0 | 1.56× faster |
| Output reuse: abs | 512 × 3, float64 | 765.4 | 488.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,467.0 | 935.0 | 1.57× faster |
| Arguments: transpose axes | 8 × 3, float64 | 467.0 | 297.4 | 1.57× faster |
| concatenate | 1,024 elements | 1,013.6 | 643.7 | 1.57× faster |
| greater equal | 1,024 elements | 567.7 | 360.5 | 1.57× faster |
| integer divide | 1,024 elements, int64 | 2,457.0 | 1,558.1 | 1.58× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,001.7 | 635.0 | 1.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,548.5 | 2,246.0 | 1.58× faster |
| Arguments: empty like shape | 8 × 3, float64 | 387.5 | 244.9 | 1.58× faster |
| flip | 3 elements | 409.3 | 258.5 | 1.58× faster |
| nvarray | 3 elements | 170.3 | 107.5 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,045.0 | 2,544.5 | 1.59× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,363.0 | 856.5 | 1.59× faster |
| flip | 1,024 elements | 411.1 | 258.2 | 1.59× faster |
| integer operator.multiply | 1,024 elements, int64 | 859.9 | 539.7 | 1.59× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 831.6 | 521.7 | 1.59× faster |
| Arguments: fromiter count | 8 Python integers | 685.1 | 429.2 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,983.5 | 2,493.0 | 1.60× faster |
| Output reuse: logical not | 8 × 3, float64 | 399.7 | 249.5 | 1.60× faster |
| concatenate | 3 elements | 589.2 | 367.1 | 1.61× faster |
| empty | 3 elements | 167.2 | 104.0 | 1.61× faster |
| Output reuse: subtract | 512 × 3, float64 | 953.3 | 592.2 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,979.0 | 2,469.0 | 1.61× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,117.0 | 693.0 | 1.61× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,596.8 | 3,469.2 | 1.61× faster |
| greater | 1,024 elements | 581.9 | 360.6 | 1.61× faster |
| Output reuse: multiply | 512 × 3, float64 | 965.6 | 598.2 | 1.61× faster |
| less | 1,024 elements | 586.1 | 363.0 | 1.61× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,510.7 | 1,546.1 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,158.5 | 3,175.0 | 1.62× faster |
| zeros | 3 elements | 169.0 | 104.0 | 1.62× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,829.6 | 2,356.1 | 1.63× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,767.0 | 1,084.5 | 1.63× faster |
| where(condition): 1d | 8 elements | 375.4 | 229.8 | 1.63× faster |
| log | 1,024 elements | 6,062.0 | 3,674.4 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,113.0 | 12,176.5 | 1.65× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,152.0 | 697.2 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,985.5 | 11,479.5 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,201.0 | 11,002.5 | 1.65× faster |
| not equal | 1,024 elements | 546.0 | 329.6 | 1.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,194.5 | 11,573.5 | 1.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,733.5 | 11,835.5 | 1.67× faster |
| fromiter | 3 elements | 526.7 | 315.1 | 1.67× faster |
| Output reuse: log | 512 × 3, float64 | 8,825.0 | 5,278.3 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,840.0 | 1,097.5 | 1.68× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,114.6 | 664.6 | 1.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,765.5 | 11,761.0 | 1.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,171.5 | 2,477.0 | 1.68× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,543.0 | 2,101.8 | 1.69× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,781.5 | 1,055.0 | 1.69× faster |
| ndim | 3 elements | 179.8 | 106.3 | 1.69× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,810.5 | 1,069.0 | 1.69× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 968.0 | 571.0 | 1.70× faster |
| where | 1,024 elements | 1,740.3 | 1,026.2 | 1.70× faster |
| ndim | 1,024 elements | 179.8 | 106.0 | 1.70× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,208.5 | 10,137.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,734.0 | 2,786.5 | 1.70× faster |
| in-place power | 1,024 elements | 798.5 | 469.5 | 1.70× faster |
| less equal | 1,024 elements | 563.4 | 330.9 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,704.0 | 2,760.0 | 1.70× faster |
| logical or | 1,024 elements | 1,611.0 | 943.2 | 1.71× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,163.4 | 1,266.5 | 1.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,293.5 | 11,875.5 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,637.5 | 956.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,596.5 | 931.5 | 1.71× faster |
| var | 1,024 elements | 10,578.6 | 6,169.1 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,585.5 | 920.0 | 1.72× faster |
| integer operator.subtract | 1,024 elements, int64 | 750.9 | 435.4 | 1.72× faster |
| add | 3 elements | 370.0 | 214.1 | 1.73× faster |
| Output reuse: clip | 512 × 3, float64 | 2,473.9 | 1,430.6 | 1.73× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,675.0 | 968.0 | 1.73× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,621.5 | 937.0 | 1.73× faster |
| multiply | 3 elements | 369.8 | 213.2 | 1.73× faster |
| copysign | 3 elements | 395.2 | 227.8 | 1.73× faster |
| diagonal | 1 × 3 | 624.2 | 359.5 | 1.74× faster |
| equal | 1,024 elements | 572.9 | 329.9 | 1.74× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,592.5 | 915.5 | 1.74× faster |
| subtract | 3 elements | 368.8 | 211.9 | 1.74× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,521.0 | 4,891.5 | 1.74× faster |
| random.rand | 1,024 elements | 6,200.9 | 3,556.9 | 1.74× faster |
| empty like | 3 elements | 280.6 | 160.6 | 1.75× faster |
| Array method: min | 1,024 elements | 724.1 | 414.2 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,899.5 | 2,797.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 431.5 | 245.5 | 1.76× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,840.7 | 2,184.1 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,816.0 | 2,738.0 | 1.76× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 441.8 | 251.1 | 1.76× faster |
| Output reuse: exp | 512 × 3, float64 | 8,638.0 | 4,892.0 | 1.77× faster |
| exp | 1,024 elements | 6,031.1 | 3,411.3 | 1.77× faster |
| isinf | 1,024 elements | 591.4 | 334.5 | 1.77× faster |
| Arguments: bincount weights | 8 elements | 526.5 | 297.1 | 1.77× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 434.0 | 243.4 | 1.78× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,895.5 | 2,183.0 | 1.78× faster |
| diagonal | 32 × 32 | 643.0 | 360.3 | 1.78× faster |
| Output reuse: stack | 512 × 3, float64 | 7,180.2 | 4,017.8 | 1.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,384.5 | 4,680.5 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 2,877.8 | 1,605.6 | 1.79× faster |
| size | 1,024 elements | 217.6 | 121.3 | 1.79× faster |
| Output reuse: take | 8 × 3, float64 | 1,541.3 | 858.7 | 1.79× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,901.0 | 9,401.5 | 1.80× faster |
| integer operator.add | 1,024 elements, int64 | 782.2 | 435.1 | 1.80× faster |
| fmax | 3 elements | 427.9 | 238.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,913.5 | 4,953.0 | 1.80× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,312.5 | 1,838.2 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,229.5 | 682.0 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 442.9 | 245.1 | 1.81× faster |
| Output reuse: radians | 8 × 3, float64 | 397.3 | 219.8 | 1.81× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,652.5 | 914.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,822.0 | 3,771.0 | 1.81× faster |
| Array method: max | 1,024 elements | 719.7 | 397.7 | 1.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,385.0 | 14,016.0 | 1.81× faster |
| nvarray | 1,024 elements | 304.9 | 168.1 | 1.81× faster |
| size | 3 elements | 219.7 | 121.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,528.0 | 3,591.0 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,259.0 | 14,435.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,965.0 | 4,927.0 | 1.82× faster |
| var | 3 elements | 8,724.4 | 4,790.9 | 1.82× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,969.0 | 2,178.0 | 1.82× faster |
| integer subtract | 1,024 elements, int64 | 658.4 | 361.1 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,736.5 | 950.5 | 1.83× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,657.0 | 14,042.5 | 1.83× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 979.2 | 535.1 | 1.83× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,371.0 | 749.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,671.5 | 913.0 | 1.83× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,290.0 | 14,357.5 | 1.83× faster |
| array | 3 elements | 345.1 | 187.9 | 1.84× faster |
| fabs | 3 elements | 359.6 | 195.7 | 1.84× faster |
| negative | 1,024 elements | 544.6 | 295.8 | 1.84× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 949.5 | 515.5 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,402.0 | 2,929.5 | 1.84× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,410.2 | 764.7 | 1.84× faster |
| atleast 2d | 3 elements | 465.3 | 252.2 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,757.0 | 950.5 | 1.85× faster |
| arcsinh | 3 elements | 402.0 | 217.3 | 1.85× faster |
| sinh | 3 elements | 396.7 | 214.4 | 1.85× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,686.0 | 911.0 | 1.85× faster |
| atleast 2d | 1,024 elements | 467.2 | 252.2 | 1.85× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,699.5 | 916.5 | 1.85× faster |
| bincount | 3 elements | 355.3 | 191.5 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,911.5 | 3,180.5 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,125.0 | 1,676.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,750.0 | 2,544.5 | 1.87× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,225.5 | 2,262.5 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,894.5 | 3,155.5 | 1.87× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 377.8 | 202.2 | 1.87× faster |
| Array method: flatten | 3 elements | 249.1 | 133.2 | 1.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,142.0 | 12,369.0 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,417.8 | 756.8 | 1.87× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,069.5 | 2,171.0 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,619.0 | 12,032.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,381.0 | 734.0 | 1.88× faster |
| fmin | 3 elements | 438.0 | 232.7 | 1.88× faster |
| 3D vector component-wise multiplication | pre-existing rows | 398.9 | 211.3 | 1.89× faster |
| Arguments: tobytes order | 512 × 3, float64 | 983.7 | 520.4 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,114.5 | 1,645.0 | 1.89× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,667.4 | 2,463.4 | 1.89× faster |
| Output reuse: greater equal | 512 × 3, float64 | 804.1 | 424.3 | 1.90× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,093.0 | 2,157.5 | 1.90× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,814.0 | 2,536.5 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,471.0 | 2,355.0 | 1.90× faster |
| invert | 1,024 elements | 576.9 | 303.7 | 1.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,446.5 | 1,813.5 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,305.0 | 2,791.0 | 1.90× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,734.5 | 2,488.5 | 1.90× faster |
| sin out | 8 elements | 427.2 | 224.5 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,525.0 | 2,903.0 | 1.90× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 994.0 | 520.5 | 1.91× faster |
| Array method: copy | 3 elements | 243.2 | 127.3 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,413.5 | 4,922.5 | 1.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,610.0 | 12,858.0 | 1.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,392.5 | 727.0 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,879.5 | 11,943.0 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 285.5 | 149.0 | 1.92× faster |
| bitwise invert | 1,024 elements | 575.6 | 300.1 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,775.0 | 2,488.5 | 1.92× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,627.5 | 9,181.0 | 1.92× faster |
| Output reuse: divide | 8 × 3, float64 | 625.5 | 325.7 | 1.92× faster |
| 3D vector addition | pre-existing rows | 398.9 | 207.6 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,466.5 | 2,323.5 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,473.0 | 2,847.0 | 1.92× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,370.5 | 711.5 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,407.5 | 2,284.5 | 1.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,802.0 | 12,336.5 | 1.93× faster |
| 3D vector subtraction | pre-existing rows | 397.1 | 205.4 | 1.93× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.6 | 206.1 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,292.5 | 2,218.5 | 1.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,504.0 | 12,647.0 | 1.94× faster |
| bitwise not | 1,024 elements | 575.2 | 296.8 | 1.94× faster |
| 2D vector subtraction | pre-existing rows | 395.8 | 204.2 | 1.94× faster |
| interp.periodic | 1,024 elements | 38,514.8 | 19,866.8 | 1.94× faster |
| 2D vector addition | pre-existing rows | 398.5 | 205.5 | 1.94× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,179.1 | 608.0 | 1.94× faster |
| Output reuse: greater | 512 × 3, float64 | 824.1 | 424.5 | 1.94× faster |
| bitwise xor | 1,024 elements | 723.7 | 372.3 | 1.94× faster |
| logical xor | 3 elements | 369.9 | 190.2 | 1.94× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,276.0 | 2,195.5 | 1.95× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,025.0 | 2,578.0 | 1.95× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,371.5 | 703.5 | 1.95× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,374.0 | 704.0 | 1.95× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,295.5 | 1,175.0 | 1.95× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,915.5 | 2,513.5 | 1.96× faster |
| expm1 | 3 elements | 377.9 | 193.0 | 1.96× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 718.6 | 365.9 | 1.96× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,380.0 | 702.5 | 1.96× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 722.1 | 367.5 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,646.0 | 4,908.5 | 1.97× faster |
| arcsin | 3 elements | 372.5 | 189.5 | 1.97× faster |
| bitwise or | 1,024 elements | 727.6 | 370.0 | 1.97× faster |
| arctan2 | 3 elements | 401.6 | 204.2 | 1.97× faster |
| log1p | 3 elements | 379.4 | 192.9 | 1.97× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,324.0 | 2,198.0 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,507.5 | 1,782.5 | 1.97× faster |
| empty | 1,024 elements | 228.9 | 116.3 | 1.97× faster |
| Output reuse: subtract | 8 × 3, float64 | 629.2 | 319.3 | 1.97× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 470.0 | 238.5 | 1.97× faster |
| degrees | 3 elements | 326.8 | 165.8 | 1.97× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,114.5 | 2,593.0 | 1.97× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,387.0 | 703.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,038.0 | 2,553.5 | 1.97× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 718.7 | 364.0 | 1.97× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,385.5 | 701.0 | 1.98× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,368.0 | 692.0 | 1.98× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,104.0 | 2,581.5 | 1.98× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,245.0 | 629.0 | 1.98× faster |
| rad2deg | 3 elements | 326.8 | 165.0 | 1.98× faster |
| divide | 3 elements | 357.3 | 180.3 | 1.98× faster |
| true divide | 3 elements | 358.0 | 180.6 | 1.98× faster |
| column stack | 1,024 elements | 2,633.0 | 1,328.1 | 1.98× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 706.0 | 355.9 | 1.98× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,032.0 | 520.0 | 1.98× faster |
| rint | 3 elements | 361.4 | 182.0 | 1.99× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,970.0 | 1,998.5 | 1.99× faster |
| deg2rad | 3 elements | 326.5 | 164.3 | 1.99× faster |
| logical or | 3 elements | 374.2 | 188.2 | 1.99× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,877.5 | 2,453.0 | 1.99× faster |
| operator.xor | 1,024 elements | 722.2 | 363.1 | 1.99× faster |
| fmin.different | 3 elements | 389.3 | 195.7 | 1.99× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,386.0 | 696.5 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,543.5 | 775.0 | 1.99× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,159.0 | 2,588.5 | 1.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,851.0 | 2,433.5 | 1.99× faster |
| Output reuse: multiply | 8 × 3, float64 | 625.8 | 313.7 | 1.99× faster |
| radians | 3 elements | 326.6 | 163.6 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,269.0 | 2,633.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,970.5 | 2,480.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,399.0 | 698.0 | 2.00× faster |
| arctan | 3 elements | 373.7 | 186.4 | 2.00× faster |
| Output reuse: add | 8 × 3, float64 | 643.6 | 320.9 | 2.01× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,099.5 | 2,044.0 | 2.01× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,467.5 | 731.5 | 2.01× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 451.5 | 225.0 | 2.01× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,470.0 | 730.0 | 2.01× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,370.5 | 1,177.0 | 2.01× faster |
| log10 | 3 elements | 383.9 | 190.6 | 2.01× faster |
| log | 3 elements | 372.7 | 185.0 | 2.01× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,422.0 | 704.0 | 2.02× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,404.0 | 695.0 | 2.02× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,388.0 | 685.5 | 2.02× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,214.9 | 13,928.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,171.0 | 2,552.5 | 2.03× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 465.0 | 229.5 | 2.03× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,422.0 | 701.0 | 2.03× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,041.0 | 513.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,825.5 | 2,862.5 | 2.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,796.5 | 882.0 | 2.04× faster |
| empty like | 1,024 elements | 313.9 | 154.1 | 2.04× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,423.5 | 698.5 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,094.0 | 2,497.5 | 2.04× faster |
| abs | 1,024 elements | 598.9 | 293.4 | 2.04× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 7,048.0 | 3,451.0 | 2.04× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,462.0 | 715.0 | 2.04× faster |
| integer operator.invert | 1,024 elements, int64 | 598.2 | 292.5 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,936.5 | 3,388.0 | 2.05× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,188.0 | 579.0 | 2.05× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,404.5 | 684.5 | 2.05× faster |
| Array method: all | 1,024 elements | 1,407.3 | 685.4 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,333.0 | 2,595.5 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,539.0 | 749.0 | 2.05× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,549.4 | 1,725.4 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,950.0 | 3,375.5 | 2.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,740.0 | 3,750.0 | 2.06× faster |
| cumprod | 1,024 elements | 5,239.5 | 2,538.2 | 2.06× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,062.5 | 514.5 | 2.07× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,070.7 | 1,968.9 | 2.07× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,437.5 | 694.5 | 2.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,767.0 | 2,303.0 | 2.07× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,464.0 | 707.0 | 2.07× faster |
| exp | 3 elements | 373.6 | 180.2 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,798.0 | 867.0 | 2.07× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,467.5 | 707.5 | 2.07× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,241.5 | 598.5 | 2.07× faster |
| Arguments: interp period | 512 elements | 16,745.5 | 8,068.9 | 2.08× faster |
| arange | 1,024 elements | 694.8 | 334.6 | 2.08× faster |
| integer remainder | 3 elements, int64 | 383.0 | 184.4 | 2.08× faster |
| integer mod | 3 elements, int64 | 383.3 | 184.5 | 2.08× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,468.5 | 2,632.0 | 2.08× faster |
| where(condition): 2d | 8 × 2 | 683.4 | 328.9 | 2.08× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,482.5 | 712.5 | 2.08× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,211.0 | 582.0 | 2.08× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,197.0 | 575.0 | 2.08× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 474.5 | 227.5 | 2.09× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,834.0 | 10,942.0 | 2.09× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,485.0 | 1,668.5 | 2.09× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,475.0 | 705.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,076.0 | 2,900.5 | 2.09× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,496.0 | 714.0 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,593.5 | 760.0 | 2.10× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,212.0 | 578.0 | 2.10× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,130.5 | 10,544.5 | 2.10× faster |
| isnan | 3 elements | 377.7 | 179.8 | 2.10× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,397.4 | 665.0 | 2.10× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,560.0 | 3,592.5 | 2.10× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,486.5 | 1,656.0 | 2.11× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 473.0 | 224.5 | 2.11× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,969.0 | 1,883.0 | 2.11× faster |
| absolute | 1,024 elements | 619.1 | 293.3 | 2.11× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,364.5 | 1,120.0 | 2.11× faster |
| integer floor divide | 3 elements, int64 | 384.1 | 181.9 | 2.11× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,523.5 | 1,668.5 | 2.11× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,469.0 | 695.5 | 2.11× faster |
| log2 | 3 elements | 395.5 | 187.1 | 2.11× faster |
| squared distance | 1,024 elements | 1,605.3 | 758.7 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,284.0 | 10,985.0 | 2.12× faster |
| Output reuse: less | 512 × 3, float64 | 808.2 | 380.7 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,513.0 | 1,653.5 | 2.12× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,898.1 | 2,303.2 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,837.5 | 2,274.5 | 2.13× faster |
| random.uniform | 1,024 elements | 7,834.2 | 3,681.8 | 2.13× faster |
| signbit | 3 elements | 364.2 | 171.1 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,089.0 | 2,389.0 | 2.13× faster |
| prod | 1,024 elements | 2,425.0 | 1,138.0 | 2.13× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,227.5 | 574.5 | 2.14× faster |
| Array method: astype | 3 elements | 309.6 | 144.8 | 2.14× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,375.0 | 641.0 | 2.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,025.0 | 2,342.5 | 2.15× faster |
| Output reuse: concatenate | 8 × 3, float64 | 810.6 | 377.8 | 2.15× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,281.5 | 597.0 | 2.15× faster |
| operator.divmod | 3 elements | 1,037.5 | 483.0 | 2.15× faster |
| Output reuse: less equal | 512 × 3, float64 | 808.2 | 376.1 | 2.15× faster |
| Output reuse: sqrt | 8 × 3, float64 | 374.6 | 174.3 | 2.15× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,985.2 | 923.4 | 2.15× faster |
| Output reuse: sign | 8 × 3, float64 | 404.8 | 188.2 | 2.15× faster |
| integer divmod | 3 elements, int64 | 994.0 | 461.7 | 2.15× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,844.0 | 2,711.5 | 2.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,119.5 | 1,447.0 | 2.16× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,233.0 | 1,499.5 | 2.16× faster |
| integer power | 3 elements, int64 | 362.9 | 168.3 | 2.16× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,032.0 | 478.5 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,861.5 | 10,596.5 | 2.16× faster |
| Output reuse: rint | 8 × 3, float64 | 373.9 | 173.3 | 2.16× faster |
| integer pow | 3 elements, int64 | 362.9 | 168.2 | 2.16× faster |
| Output reuse: equal | 512 × 3, float64 | 818.1 | 379.0 | 2.16× faster |
| right shift | 3 elements | 362.9 | 168.0 | 2.16× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,362.0 | 2,480.0 | 2.16× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,186.0 | 547.5 | 2.17× faster |
| bitwise xor | 3 elements | 363.9 | 167.9 | 2.17× faster |
| integer less | 3 elements, int64 | 364.8 | 168.3 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,515.5 | 698.5 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,796.0 | 1,749.5 | 2.17× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,549.0 | 5,779.8 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,429.5 | 1,579.5 | 2.17× faster |
| Output reuse: ceil | 8 × 3, float64 | 386.1 | 177.7 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,690.0 | 1,698.0 | 2.17× faster |
| Output reuse: not equal | 512 × 3, float64 | 822.8 | 378.6 | 2.17× faster |
| Output reuse: signbit | 8 × 3, float64 | 379.8 | 174.6 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,441.0 | 2,500.5 | 2.18× faster |
| Output reuse: floor | 8 × 3, float64 | 386.2 | 177.4 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,034.5 | 1,852.5 | 2.18× faster |
| take | 1,024 elements | 2,285.6 | 1,048.6 | 2.18× faster |
| isfinite | 3 elements | 381.0 | 174.5 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,526.5 | 1,615.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,199.0 | 1,463.5 | 2.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,225.5 | 22,966.0 | 2.19× faster |
| integer equal | 3 elements, int64 | 364.8 | 166.8 | 2.19× faster |
| 3D vector component-wise division | pre-existing rows | 385.6 | 176.3 | 2.19× faster |
| bitwise and | 3 elements | 363.4 | 166.0 | 2.19× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,367.8 | 2,448.6 | 2.19× faster |
| bitwise or | 3 elements | 363.1 | 165.5 | 2.19× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,480.0 | 1,584.0 | 2.20× faster |
| arcsinh | 1,024 elements | 17,002.3 | 7,737.1 | 2.20× faster |
| argmax | 1,024 elements | 1,128.0 | 513.3 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,882.0 | 1,766.5 | 2.20× faster |
| integer less equal | 3 elements, int64 | 365.1 | 166.0 | 2.20× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,249.5 | 567.5 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,201.0 | 545.0 | 2.20× faster |
| integer not equal | 3 elements, int64 | 364.1 | 165.2 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,503.5 | 682.0 | 2.20× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,357.4 | 11,939.8 | 2.21× faster |
| transpose | 16 × 64 | 362.9 | 164.2 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,630.5 | 2,546.0 | 2.21× faster |
| 2D vector component-wise division | pre-existing rows | 385.4 | 174.2 | 2.21× faster |
| isinf | 3 elements | 378.5 | 171.0 | 2.21× faster |
| not equal | 3 elements | 376.3 | 170.0 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 393.2 | 177.5 | 2.22× faster |
| arange | 3 elements | 376.3 | 169.8 | 2.22× faster |
| ceil | 3 elements | 339.3 | 153.0 | 2.22× faster |
| searchsorted | 1,024 elements | 13,620.4 | 6,139.3 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,752.0 | 2,588.5 | 2.22× faster |
| less equal | 3 elements | 378.0 | 170.0 | 2.22× faster |
| hypot | 3 elements | 376.0 | 169.0 | 2.22× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,758.0 | 2,135.5 | 2.23× faster |
| copy | 3 elements | 439.6 | 197.3 | 2.23× faster |
| integer greater | 3 elements, int64 | 365.7 | 164.1 | 2.23× faster |
| Output reuse: invert | 8 × 3, int64 | 375.8 | 168.6 | 2.23× faster |
| equal | 3 elements | 379.4 | 170.1 | 2.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,139.5 | 1,407.5 | 2.23× faster |
| floor | 3 elements | 338.8 | 151.8 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,534.5 | 1,582.5 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,485.0 | 22,579.0 | 2.24× faster |
| left shift | 3 elements | 368.7 | 164.8 | 2.24× faster |
| integer greater equal | 3 elements, int64 | 366.4 | 163.6 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 796.0 | 355.0 | 2.24× faster |
| less | 3 elements | 382.4 | 170.5 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 828.0 | 369.0 | 2.24× faster |
| right shift | 1,024 elements | 754.3 | 335.6 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,332.5 | 1,925.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 859.5 | 381.5 | 2.25× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,572.1 | 2,471.0 | 2.25× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,413.7 | 626.6 | 2.26× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,235.5 | 547.0 | 2.26× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,924.5 | 2,179.0 | 2.26× faster |
| Output reuse: right shift | 8 × 3, int64 | 720.4 | 318.6 | 2.26× faster |
| sqrt out | 8 elements | 370.1 | 163.6 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,388.5 | 1,497.5 | 2.26× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,114.5 | 492.5 | 2.26× faster |
| Array protocol: pickle | 3 int64 elements | 4,286.1 | 1,892.5 | 2.26× faster |
| Output reuse: isfinite | 8 × 3, float64 | 397.3 | 175.3 | 2.27× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,294.0 | 2,335.5 | 2.27× faster |
| Output reuse: abs | 8 × 3, float64 | 388.6 | 171.4 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,844.5 | 2,135.5 | 2.27× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,164.5 | 954.0 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 849.0 | 374.0 | 2.27× faster |
| greater | 3 elements | 381.9 | 168.2 | 2.27× faster |
| Output reuse: isinf | 8 × 3, float64 | 395.6 | 174.2 | 2.27× faster |
| integer multiply | 3 elements, int64 | 362.0 | 159.4 | 2.27× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,711.0 | 2,074.0 | 2.27× faster |
| Output reuse: negative | 8 × 3, float64 | 390.1 | 171.7 | 2.27× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,191.0 | 524.0 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,732.0 | 1,640.5 | 2.27× faster |
| where(condition): 1d | 512 elements | 1,488.2 | 654.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,333.5 | 1,464.5 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,363.5 | 598.5 | 2.28× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,843.0 | 2,125.5 | 2.28× faster |
| integer add | 3 elements, int64 | 363.9 | 159.7 | 2.28× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,758.5 | 2,088.0 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,783.0 | 1,659.5 | 2.28× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,846.0 | 2,125.5 | 2.28× faster |
| Output reuse: left shift | 8 × 3, int64 | 722.5 | 316.5 | 2.28× faster |
| Output reuse: positive | 8 × 3, float64 | 387.0 | 169.5 | 2.28× faster |
| integer subtract | 3 elements, int64 | 362.6 | 158.8 | 2.28× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,502.5 | 658.0 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 789.0 | 345.0 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,418.5 | 1,494.5 | 2.29× faster |
| Array method: copy | 1,024 elements | 454.6 | 198.7 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,999.5 | 2,620.5 | 2.29× faster |
| tan | 3 elements | 340.9 | 148.6 | 2.29× faster |
| greater equal | 3 elements | 382.4 | 166.6 | 2.30× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,169.8 | 5,294.5 | 2.30× faster |
| copysign | 1,024 elements | 1,247.8 | 542.3 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,165.5 | 1,375.0 | 2.30× faster |
| integer operator.remainder | 3 elements, int64 | 406.6 | 176.6 | 2.30× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,234.0 | 535.5 | 2.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,096.5 | 2,205.0 | 2.31× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 829.9 | 359.0 | 2.31× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,557.0 | 673.5 | 2.31× faster |
| cos | 3 elements | 342.5 | 148.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,034.0 | 2,174.5 | 2.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,711.5 | 2,034.0 | 2.32× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,242.5 | 536.0 | 2.32× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,104.5 | 2,202.0 | 2.32× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,411.0 | 2,334.0 | 2.32× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,109.5 | 2,197.5 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 824.5 | 354.5 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,496.6 | 11,374.5 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,261.5 | 541.5 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,618.0 | 694.5 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,982.0 | 850.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,684.0 | 8,010.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,929.0 | 2,112.0 | 2.33× faster |
| sin | 3 elements | 341.5 | 146.3 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,382.5 | 1,449.0 | 2.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,456.5 | 623.5 | 2.34× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,217.0 | 520.5 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 790.5 | 338.0 | 2.34× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,150.5 | 1,347.0 | 2.34× faster |
| logical and | 3 elements | 373.3 | 159.5 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,719.5 | 8,418.5 | 2.34× faster |
| left shift | 1,024 elements | 736.5 | 313.4 | 2.35× faster |
| Output reuse: fabs | 8 × 3, float64 | 398.4 | 169.5 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,874.5 | 8,029.5 | 2.35× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,029.7 | 1,713.2 | 2.35× faster |
| maximum | 3 elements | 381.1 | 162.0 | 2.35× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,600.5 | 679.5 | 2.36× faster |
| minimum | 3 elements | 381.2 | 161.8 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,983.0 | 2,115.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,094.5 | 2,161.5 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,163.5 | 2,189.5 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,046.0 | 2,139.0 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,578.5 | 668.5 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 828.5 | 350.5 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,207.0 | 2,199.0 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,702.5 | 7,897.5 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,640.0 | 8,273.5 | 2.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,223.0 | 515.0 | 2.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,570.5 | 1,503.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,968.0 | 1,670.0 | 2.38× faster |
| copy | 1,024 elements | 648.8 | 272.9 | 2.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,494.0 | 2,310.0 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 882.0 | 370.5 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,184.5 | 7,629.0 | 2.38× faster |
| Array method: flatten | 1,024 elements | 462.1 | 193.7 | 2.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,866.0 | 5,393.0 | 2.39× faster |
| integer operator.power | 3 elements, int64 | 386.6 | 161.3 | 2.40× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,346.2 | 1,395.1 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,244.0 | 518.5 | 2.40× faster |
| nonzero | 3 elements | 503.9 | 209.9 | 2.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 520.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,491.0 | 1,452.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,658.0 | 2,353.0 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,136.0 | 1,720.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,245.5 | 2,178.0 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,239.0 | 3,416.5 | 2.41× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,458.6 | 1,018.8 | 2.41× faster |
| shape | 3 elements | 203.2 | 84.2 | 2.41× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.5 | 517.5 | 2.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,113.0 | 1,286.5 | 2.42× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,952.5 | 1,632.5 | 2.42× faster |
| transpose | 1 × 3 | 363.6 | 150.0 | 2.42× faster |
| arccos | 3 elements | 337.7 | 139.3 | 2.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,007.5 | 828.0 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 878.0 | 361.5 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,221.0 | 502.5 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 860.5 | 354.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,232.0 | 2,151.0 | 2.43× faster |
| shape | 1,024 elements | 203.6 | 83.7 | 2.43× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,075.5 | 1,674.5 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 636.5 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,499.0 | 1,435.5 | 2.44× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,241.0 | 509.0 | 2.44× faster |
| operator.floordiv | 3 elements | 432.3 | 177.0 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,949.0 | 2,026.0 | 2.44× faster |
| diff | 1,024 elements | 2,311.1 | 946.1 | 2.44× faster |
| in-place right shift | 1,024 elements | 1,281.0 | 524.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,899.0 | 1,185.0 | 2.45× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,564.5 | 639.5 | 2.45× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,963.0 | 7,342.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,235.0 | 2,134.0 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 826.0 | 336.5 | 2.45× faster |
| integer pow | 1,024 elements, int64 | 2,397.8 | 976.8 | 2.45× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,318.5 | 1,758.5 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,362.0 | 554.5 | 2.46× faster |
| integer power | 1,024 elements, int64 | 2,403.5 | 978.1 | 2.46× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,247.0 | 507.0 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,393.0 | 566.0 | 2.46× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,469.5 | 1,816.0 | 2.46× faster |
| unravel index | 3 elements | 767.8 | 311.9 | 2.46× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 705.5 | 286.5 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 873.0 | 354.5 | 2.46× faster |
| operator.xor | 3 elements | 396.5 | 161.0 | 2.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,967.5 | 1,611.0 | 2.46× faster |
| integer minimum | 3 elements, int64 | 371.4 | 150.7 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,504.0 | 7,909.5 | 2.47× faster |
| integer operator.less | 3 elements, int64 | 394.6 | 160.0 | 2.47× faster |
| Array protocol: iter | 1,024 int64 elements | 29,085.9 | 11,791.2 | 2.47× faster |
| integer operator.equal | 3 elements, int64 | 394.7 | 159.9 | 2.47× faster |
| Output reuse: take | 512 × 3, float64 | 3,551.2 | 1,437.7 | 2.47× faster |
| integer operator.less equal | 3 elements, int64 | 394.3 | 159.6 | 2.47× faster |
| integer operator.greater | 3 elements, int64 | 394.8 | 159.8 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 874.0 | 353.0 | 2.48× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 570.0 | 230.2 | 2.48× faster |
| integer operator.bitwise or | 3 elements, int64 | 394.1 | 159.1 | 2.48× faster |
| around.decimals | 3 elements | 2,271.8 | 917.0 | 2.48× faster |
| integer operator.not equal | 3 elements, int64 | 394.2 | 159.1 | 2.48× faster |
| arctan | 1,024 elements | 6,205.5 | 2,503.0 | 2.48× faster |
| Output reuse: vecdot | 8 × 3, float64 | 952.0 | 383.9 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,483.5 | 2,210.0 | 2.48× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,588.5 | 640.0 | 2.48× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,249.0 | 503.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,063.0 | 10,891.0 | 2.48× faster |
| invert | 3 elements | 329.8 | 132.3 | 2.49× faster |
| integer operator.greater equal | 3 elements, int64 | 397.8 | 159.4 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,350.5 | 541.0 | 2.50× faster |
| bitwise invert | 3 elements | 329.9 | 132.1 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,261.5 | 505.0 | 2.50× faster |
| positive | 3 elements | 334.3 | 133.8 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,253.5 | 10,907.5 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,633.0 | 2,254.0 | 2.50× faster |
| bitwise not | 3 elements | 329.7 | 131.9 | 2.50× faster |
| isscalar | 3 elements | 681.1 | 272.4 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,625.5 | 2,247.5 | 2.50× faster |
| log1p | 1,024 elements | 8,357.0 | 3,336.0 | 2.51× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,570.5 | 2,222.5 | 2.51× faster |
| unique: return counts | 512 elements | 13,173.2 | 5,252.0 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 817.0 | 325.5 | 2.51× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,176.0 | 1,662.0 | 2.51× faster |
| Output reuse: hypot | 8 × 3, float64 | 824.3 | 327.9 | 2.51× faster |
| Arguments: tobytes order | 8 × 3, float64 | 380.3 | 151.2 | 2.52× faster |
| interp.unordered | 3 elements | 783.3 | 311.1 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,693.0 | 10,596.5 | 2.52× faster |
| reshape | 1,024 elements | 618.6 | 245.4 | 2.52× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,931.4 | 3,542.0 | 2.52× faster |
| isscalar | 1,024 elements | 684.9 | 271.6 | 2.52× faster |
| integer operator.power | 1,024 elements, int64 | 2,449.6 | 970.9 | 2.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,172.5 | 1,653.5 | 2.52× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,592.5 | 2,216.0 | 2.52× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,986.5 | 1,182.5 | 2.53× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,436.5 | 568.5 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,402.5 | 10,447.0 | 2.53× faster |
| Output reuse: round | 8 × 3, float64 | 955.3 | 377.3 | 2.53× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,880.1 | 742.5 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,016.5 | 7,509.0 | 2.53× faster |
| arcsin | 1,024 elements | 6,198.1 | 2,447.0 | 2.53× faster |
| integer negative | 3 elements, int64 | 341.6 | 134.7 | 2.54× faster |
| sign | 3 elements | 341.1 | 134.5 | 2.54× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,636.0 | 645.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,570.5 | 1,801.5 | 2.54× faster |
| operator.right shift | 3 elements | 408.7 | 161.0 | 2.54× faster |
| divmod | 3 elements | 988.7 | 389.3 | 2.54× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 724.0 | 285.0 | 2.54× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,438.0 | 565.5 | 2.54× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,344.5 | 528.3 | 2.54× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,771.5 | 696.0 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,551.0 | 2,180.5 | 2.55× faster |
| interp | 3 elements | 780.0 | 306.3 | 2.55× faster |
| logical not | 3 elements | 335.8 | 131.6 | 2.55× faster |
| repeat | 1,024 elements | 2,806.7 | 1,099.0 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,027.0 | 793.5 | 2.55× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,272.5 | 498.0 | 2.56× faster |
| vstack | 1,024 elements | 2,381.3 | 931.9 | 2.56× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,397.5 | 546.5 | 2.56× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,397.9 | 935.9 | 2.56× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,241.5 | 8,287.5 | 2.56× faster |
| integer maximum | 3 elements, int64 | 371.4 | 144.9 | 2.56× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,623.5 | 2,193.5 | 2.56× faster |
| integer positive | 3 elements, int64 | 342.3 | 133.5 | 2.56× faster |
| result type | 3 elements | 184.5 | 71.9 | 2.57× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,086.0 | 1,202.0 | 2.57× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 714.0 | 278.0 | 2.57× faster |
| round.decimals | 3 elements | 2,329.5 | 906.8 | 2.57× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 751.0 | 292.0 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 737.0 | 286.5 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 763.5 | 296.5 | 2.58× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,409.0 | 547.0 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,047.0 | 1,182.0 | 2.58× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,499.5 | 581.0 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,021.5 | 1,170.0 | 2.58× faster |
| operator.left shift | 3 elements | 412.7 | 159.8 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,073.0 | 1,189.5 | 2.58× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,348.5 | 521.5 | 2.59× faster |
| in-place mod | 3 elements | 865.5 | 334.5 | 2.59× faster |
| result type | 1,024 elements | 184.5 | 71.3 | 2.59× faster |
| integer operator.subtract | 3 elements, int64 | 390.5 | 150.7 | 2.59× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,038.5 | 6,957.0 | 2.59× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,418.0 | 546.5 | 2.59× faster |
| integer operator.add | 3 elements, int64 | 393.1 | 151.5 | 2.59× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,331.0 | 511.5 | 2.60× faster |
| integer operator.bitwise and | 3 elements, int64 | 418.0 | 160.6 | 2.60× faster |
| integer absolute | 3 elements, int64 | 331.9 | 127.5 | 2.60× faster |
| integer abs | 3 elements, int64 | 330.4 | 126.8 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,625.0 | 2,158.0 | 2.61× faster |
| log2 | 1,024 elements | 7,404.2 | 2,840.4 | 2.61× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,449.5 | 556.0 | 2.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,262.0 | 484.0 | 2.61× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,785.2 | 4,135.4 | 2.61× faster |
| integer operator.multiply | 3 elements, int64 | 393.1 | 150.6 | 2.61× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,422.5 | 544.5 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,656.5 | 2,163.0 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,344.5 | 513.5 | 2.62× faster |
| operator.left shift | 1,024 elements | 791.9 | 302.4 | 2.62× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,453.5 | 555.0 | 2.62× faster |
| count nonzero | 3 elements | 269.8 | 103.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,339.0 | 511.0 | 2.62× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,152.0 | 1,580.5 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,400.0 | 3,197.0 | 2.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,384.5 | 9,653.5 | 2.63× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,421.0 | 540.0 | 2.63× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,550.1 | 968.9 | 2.63× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,096.0 | 1,176.0 | 2.63× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,382.0 | 1,284.5 | 2.63× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,251.8 | 855.2 | 2.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,190.0 | 1,211.5 | 2.63× faster |
| isneginf | 1,024 elements | 1,762.4 | 668.8 | 2.64× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,147.0 | 1,192.0 | 2.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,928.0 | 1,866.0 | 2.64× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,303.0 | 1,628.5 | 2.64× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,157.5 | 2,708.0 | 2.64× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 772.5 | 292.0 | 2.65× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,440.0 | 544.0 | 2.65× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,301.0 | 491.0 | 2.65× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,435.0 | 541.5 | 2.65× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,494.0 | 563.5 | 2.65× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,524.5 | 575.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,460.0 | 2,054.5 | 2.66× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,507.5 | 1,695.5 | 2.66× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,524.0 | 1,700.0 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,389.5 | 522.0 | 2.66× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 982.4 | 368.5 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,766.5 | 9,285.5 | 2.67× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,038.5 | 9,386.0 | 2.67× faster |
| frombuffer.offset | 3 elements | 475.6 | 178.1 | 2.67× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,846.5 | 4,803.7 | 2.67× faster |
| arccos | 1,024 elements | 6,331.0 | 2,365.1 | 2.68× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,688.5 | 3,244.5 | 2.68× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 403.0 | 150.4 | 2.68× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,229.5 | 3,440.3 | 2.68× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,301.0 | 2,719.0 | 2.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,652.5 | 613.5 | 2.69× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 736.0 | 273.0 | 2.70× faster |
| matmul | 1,024 elements | 884.3 | 327.7 | 2.70× faster |
| array equiv | 1,024 elements | 1,865.6 | 690.7 | 2.70× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,573.0 | 2,062.0 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,502.5 | 1,664.5 | 2.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,147.5 | 424.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,568.0 | 2,052.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,140.5 | 9,260.0 | 2.71× faster |
| frombuffer.offset | 1,024 elements | 486.2 | 179.0 | 2.72× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,446.5 | 532.5 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,082.0 | 8,853.0 | 2.72× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,520.0 | 1,658.5 | 2.73× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,765.5 | 1,748.5 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,518.0 | 1,657.5 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,507.0 | 1,653.0 | 2.73× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,365.0 | 500.5 | 2.73× faster |
| integer true divide | 3 elements, int64 | 805.4 | 295.3 | 2.73× faster |
| integer divide | 3 elements, int64 | 805.8 | 295.3 | 2.73× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,522.0 | 557.5 | 2.73× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,566.5 | 6,795.0 | 2.73× faster |
| operator.right shift | 1,024 elements | 878.3 | 321.4 | 2.73× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,627.0 | 2,057.5 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,117.0 | 1,505.0 | 2.74× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,614.0 | 590.0 | 2.74× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,958.5 | 6,929.0 | 2.74× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,594.5 | 1,674.0 | 2.74× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,734.0 | 1,724.0 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 879.0 | 320.0 | 2.75× faster |
| sqrt | 3 elements | 326.9 | 119.0 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,567.0 | 570.0 | 2.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,545.5 | 562.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,523.5 | 8,911.0 | 2.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,527.5 | 555.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,704.0 | 1,699.0 | 2.77× faster |
| where(condition): 2d | 512 × 2 | 5,526.8 | 1,994.8 | 2.77× faster |
| integer operator.invert | 3 elements, int64 | 349.1 | 126.0 | 2.77× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 763.0 | 275.0 | 2.77× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,112.0 | 760.5 | 2.78× faster |
| 3D vector absolute value | pre-existing rows | 342.8 | 123.4 | 2.78× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,490.5 | 536.5 | 2.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,495.0 | 537.5 | 2.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,512.0 | 543.5 | 2.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,607.0 | 1,656.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,423.0 | 1,230.0 | 2.78× faster |
| 2D vector absolute value | pre-existing rows | 342.9 | 123.2 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,401.5 | 1,221.5 | 2.78× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,221.0 | 6,898.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,341.0 | 1,199.0 | 2.79× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,203.2 | 4,731.1 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,647.0 | 1,665.0 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,832.5 | 1,371.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,419.5 | 1,223.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,410.0 | 1,576.5 | 2.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,646.0 | 1,659.5 | 2.80× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 856.0 | 305.5 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,827.0 | 1,365.5 | 2.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,405.0 | 501.0 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,431.5 | 1,579.5 | 2.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,641.5 | 1,653.0 | 2.81× faster |
| 3D vector unary plus | pre-existing rows | 354.5 | 126.2 | 2.81× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,523.0 | 542.0 | 2.81× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,080.5 | 6,778.0 | 2.82× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,250.7 | 1,154.7 | 2.82× faster |
| sort | 3 elements, non-monotonic | 793.4 | 281.8 | 2.82× faster |
| integer operator.true divide | 3 elements, int64 | 828.0 | 294.0 | 2.82× faster |
| fliplr | 1,024 elements | 343.6 | 122.0 | 2.82× faster |
| absolute | 3 elements | 342.7 | 121.6 | 2.82× faster |
| dot | 1,024 elements | 659.8 | 234.1 | 2.82× faster |
| nonzero | 1,024 elements | 2,899.8 | 1,028.7 | 2.82× faster |
| negative | 3 elements | 348.1 | 123.4 | 2.82× faster |
| reshape | 3 elements | 644.3 | 228.3 | 2.82× faster |
| 2D vector unary plus | pre-existing rows | 353.9 | 125.4 | 2.82× faster |
| abs | 3 elements | 344.1 | 121.9 | 2.82× faster |
| inner | 1,024 elements | 803.0 | 284.3 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,386.5 | 1,197.5 | 2.83× faster |
| integer operator.positive | 3 elements, int64 | 356.5 | 125.9 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,564.5 | 552.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,423.0 | 502.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,931.0 | 1,385.0 | 2.84× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,902.0 | 1,373.0 | 2.84× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,546.8 | 3,357.7 | 2.84× faster |
| array equal | 1,024 elements | 1,662.1 | 584.1 | 2.85× faster |
| integer operator.negative | 3 elements, int64 | 361.0 | 126.7 | 2.85× faster |
| random.rand | 3 elements | 498.6 | 174.9 | 2.85× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,521.0 | 533.0 | 2.85× faster |
| fliplr | 3 elements | 347.7 | 121.7 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,898.5 | 1,364.5 | 2.86× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,498.2 | 524.1 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,573.5 | 1,249.5 | 2.86× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,508.5 | 2,274.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,612.0 | 563.0 | 2.86× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,587.0 | 554.0 | 2.86× faster |
| column stack | 3 elements | 1,637.7 | 571.6 | 2.87× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,352.5 | 1,518.5 | 2.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,357.5 | 2.87× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,611.0 | 560.5 | 2.87× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,482.0 | 515.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,637.0 | 2,299.5 | 2.89× faster |
| integer operator.absolute | 3 elements, int64 | 350.7 | 121.5 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,577.0 | 2,277.5 | 2.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,932.5 | 1,361.0 | 2.89× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,442.0 | 499.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,658.5 | 2,303.5 | 2.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,627.5 | 563.0 | 2.89× faster |
| in-place floor divide | 3 elements | 896.5 | 309.5 | 2.90× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,508.0 | 520.5 | 2.90× faster |
| integer positive | 1,024 elements, int64 | 581.8 | 200.6 | 2.90× faster |
| diag | 3 elements | 1,017.1 | 349.0 | 2.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,120.5 | 726.5 | 2.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,037.5 | 1,379.5 | 2.93× faster |
| Arguments: index range | 512 × 3, float64 | 27,125.8 | 9,266.2 | 2.93× faster |
| vstack | 3 elements | 1,786.9 | 609.9 | 2.93× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,523.5 | 1,202.5 | 2.93× faster |
| Output reuse: maximum | 8 × 3, float64 | 640.3 | 218.4 | 2.93× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,621.0 | 552.5 | 2.93× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,781.0 | 1,628.0 | 2.94× faster |
| distance | 1,024 elements | 2,375.9 | 807.8 | 2.94× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,421.5 | 482.5 | 2.95× faster |
| in-place bitwise xor | 1,024 elements | 1,164.0 | 395.0 | 2.95× faster |
| Output reuse: clip | 8 × 3, float64 | 1,857.3 | 630.1 | 2.95× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,638.0 | 555.5 | 2.95× faster |
| argmin | 1,024 elements | 1,124.1 | 381.1 | 2.95× faster |
| random.randint | 1,024 elements | 11,714.1 | 3,967.5 | 2.95× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,640.5 | 4,617.5 | 2.95× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,442.5 | 488.0 | 2.96× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,617.0 | 1,561.5 | 2.96× faster |
| eye | 2 × 2 | 1,017.6 | 343.8 | 2.96× faster |
| Output reuse: minimum | 8 × 3, float64 | 648.0 | 218.9 | 2.96× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 596.5 | 201.1 | 2.97× faster |
| diag | 32 elements | 1,335.6 | 449.8 | 2.97× faster |
| ones | 1,024 elements | 1,122.9 | 378.1 | 2.97× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,668.0 | 1,234.0 | 2.97× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 899.5 | 302.5 | 2.97× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,625.0 | 545.5 | 2.98× faster |
| ptp | 1,024 elements | 2,385.9 | 797.6 | 2.99× faster |
| in-place left shift | 1,024 elements | 1,187.0 | 396.0 | 3.00× faster |
| Output reuse: radians | 512 × 3, float64 | 2,413.3 | 803.5 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,518.0 | 505.0 | 3.01× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,659.5 | 1,549.5 | 3.01× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,602.0 | 532.5 | 3.01× faster |
| array equiv | 3 elements | 1,465.7 | 486.7 | 3.01× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,536.5 | 510.0 | 3.01× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,365.5 | 1,445.5 | 3.02× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,874.0 | 2,597.0 | 3.03× faster |
| operator.matmul | 1,024 elements | 892.7 | 293.9 | 3.04× faster |
| linspace: dtype=bool | 512 samples | 6,151.7 | 2,023.3 | 3.04× faster |
| flatnonzero | 1,024 elements | 3,408.8 | 1,121.0 | 3.04× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,548.5 | 2,152.5 | 3.04× faster |
| expm1 | 1,024 elements | 7,454.9 | 2,449.3 | 3.04× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 775.0 | 254.5 | 3.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,637.0 | 537.0 | 3.05× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,662.0 | 545.0 | 3.05× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,664.2 | 4,471.5 | 3.06× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,551.0 | 507.5 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,596.5 | 5,096.0 | 3.06× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,679.5 | 548.5 | 3.06× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,739.7 | 3,180.7 | 3.06× faster |
| bool | scalar 3 | 257.4 | 84.0 | 3.06× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,924.0 | 2,585.0 | 3.07× faster |
| bool | scalar 1,024 | 257.5 | 83.8 | 3.07× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,746.0 | 567.5 | 3.08× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,666.5 | 540.0 | 3.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,738.0 | 7,037.0 | 3.09× faster |
| linspace: dtype=int64 | 512 samples | 6,988.2 | 2,255.5 | 3.10× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,594.5 | 514.5 | 3.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,594.5 | 514.5 | 3.10× faster |
| Output reuse: divmod | 512 × 3, float64 | 15,030.0 | 4,847.8 | 3.10× faster |
| array equal | 3 elements | 1,258.5 | 405.4 | 3.10× faster |
| flatnonzero | 3 elements | 923.9 | 297.1 | 3.11× faster |
| linspace: endpoint=False | 512 samples | 4,788.4 | 1,538.1 | 3.11× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,716.5 | 551.0 | 3.12× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,543.8 | 814.9 | 3.12× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,120.0 | 4,842.0 | 3.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,824.5 | 2,185.0 | 3.12× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,440.5 | 6,862.0 | 3.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,549.5 | 495.5 | 3.13× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,187.4 | 699.1 | 3.13× faster |
| isposinf | 1,024 elements | 2,197.8 | 699.2 | 3.14× faster |
| Array protocol: contains | 1,024 int64 elements | 1,794.6 | 570.8 | 3.14× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,092.7 | 347.3 | 3.15× faster |
| around | 1,024 elements | 1,391.9 | 442.1 | 3.15× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,555.5 | 494.0 | 3.15× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 651.2 | 206.7 | 3.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,543.0 | 4,297.0 | 3.15× faster |
| Output reuse: fmax | 8 × 3, float64 | 660.9 | 209.3 | 3.16× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,475.0 | 7,114.5 | 3.16× faster |
| Output reuse: fmin | 8 × 3, float64 | 661.7 | 209.4 | 3.16× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,628.0 | 515.0 | 3.16× faster |
| 3D vector negation | pre-existing rows | 363.0 | 114.7 | 3.16× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,318.0 | 731.9 | 3.17× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 666.1 | 210.3 | 3.17× faster |
| 2D vector negation | pre-existing rows | 362.2 | 114.3 | 3.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,205.5 | 694.0 | 3.18× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,209.7 | 695.2 | 3.18× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,681.0 | 4,927.0 | 3.18× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,610.5 | 506.0 | 3.18× faster |
| nanmin | 1,024 elements, finite/NaN | 2,853.7 | 894.7 | 3.19× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,945.5 | 4,683.0 | 3.19× faster |
| stack | 1,024 elements | 2,818.9 | 882.7 | 3.19× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,908.6 | 597.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,625.0 | 508.0 | 3.20× faster |
| moveaxis | 16 × 64 | 2,125.3 | 664.3 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,551.0 | 484.0 | 3.20× faster |
| broadcast arrays | 3 elements | 1,132.9 | 353.5 | 3.20× faster |
| broadcast arrays | 1,024 elements | 1,133.7 | 353.3 | 3.21× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,754.0 | 5,839.0 | 3.21× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,556.5 | 484.5 | 3.21× faster |
| trace | 32 × 32 | 1,012.8 | 315.1 | 3.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,656.0 | 515.0 | 3.22× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,599.0 | 496.1 | 3.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,850.5 | 1,504.0 | 3.23× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,586.0 | 491.0 | 3.23× faster |
| squared length | 1,024 elements | 736.5 | 228.0 | 3.23× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,157.0 | 666.9 | 3.23× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,705.5 | 525.0 | 3.25× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,356.0 | 417.0 | 3.25× faster |
| deg2rad | 1,024 elements | 1,756.3 | 539.6 | 3.25× faster |
| Arguments: searchsorted right | 512 elements | 1,007.8 | 309.1 | 3.26× faster |
| Array method: prod | 3 elements | 661.8 | 202.9 | 3.26× faster |
| moveaxis | 1 × 3 | 2,149.9 | 658.5 | 3.26× faster |
| linspace: dtype=float64 | 512 samples | 5,636.1 | 1,725.4 | 3.27× faster |
| Output reuse: equal | 8 × 3, float64 | 627.1 | 191.5 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,372.0 | 1,638.0 | 3.28× faster |
| diff | 3 elements | 1,721.3 | 524.0 | 3.28× faster |
| radians | 1,024 elements | 1,766.4 | 537.0 | 3.29× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,066.8 | 930.4 | 3.30× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,195.4 | 968.3 | 3.30× faster |
| cumsum | 1,024 elements | 3,843.4 | 1,164.5 | 3.30× faster |
| log10 | 1,024 elements | 9,359.2 | 2,835.7 | 3.30× faster |
| Output reuse: greater equal | 8 × 3, float64 | 630.1 | 190.8 | 3.30× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,388.5 | 7,074.0 | 3.31× faster |
| Output reuse: less | 8 × 3, float64 | 624.0 | 188.6 | 3.31× faster |
| Output reuse: stack | 8 × 3, float64 | 2,360.3 | 712.5 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,245.5 | 1,281.0 | 3.31× faster |
| Output reuse: greater | 8 × 3, float64 | 631.8 | 190.5 | 3.32× faster |
| Output reuse: copysign | 8 × 3, float64 | 623.2 | 187.9 | 3.32× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,671.0 | 503.5 | 3.32× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,812.5 | 1,147.5 | 3.32× faster |
| Output reuse: less equal | 8 × 3, float64 | 628.2 | 189.0 | 3.32× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,564.0 | 3,479.0 | 3.32× faster |
| Output reuse: not equal | 8 × 3, float64 | 629.6 | 189.0 | 3.33× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 379.1 | 113.6 | 3.34× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,278.0 | 1,580.5 | 3.34× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,519.9 | 454.7 | 3.34× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,846.5 | 1,150.5 | 3.34× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,585.0 | 473.5 | 3.35× faster |
| in-place power | 3 elements | 459.5 | 137.0 | 3.35× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,616.8 | 481.4 | 3.36× faster |
| round | 1,024 elements | 1,335.4 | 397.3 | 3.36× faster |
| ones like | 1,024 elements | 1,393.0 | 414.3 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,245.5 | 3.37× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,640.1 | 4,042.3 | 3.37× faster |
| nanmax | 1,024 elements, finite/NaN | 2,886.8 | 853.5 | 3.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,603.0 | 472.5 | 3.39× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,693.0 | 499.0 | 3.39× faster |
| full like | 1,024 elements | 1,158.5 | 341.2 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,189.5 | 1,527.5 | 3.40× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,704.5 | 1,381.5 | 3.41× faster |
| eye | 32 × 32 | 1,459.2 | 428.5 | 3.41× faster |
| Array method: sum | 1,024 elements | 781.0 | 229.3 | 3.41× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,528.1 | 448.5 | 3.41× faster |
| Array method: max | 3 elements | 543.8 | 159.6 | 3.41× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,771.5 | 1,399.5 | 3.41× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,661.0 | 1,367.0 | 3.41× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,074.0 | 1,488.0 | 3.41× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,838.5 | 539.1 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,079.0 | 3,539.5 | 3.41× faster |
| trace | 1 × 3 | 988.9 | 289.7 | 3.41× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,729.5 | 1,090.5 | 3.42× faster |
| Output reuse: positive | 512 × 3, float64 | 1,010.4 | 295.4 | 3.42× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,669.0 | 1,365.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,399.0 | 3,616.5 | 3.43× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,330.5 | 388.0 | 3.43× faster |
| full | 1,024 elements | 1,019.3 | 297.2 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,257.0 | 3,859.0 | 3.44× faster |
| in-place bitwise and | 1,024 elements | 1,144.5 | 333.0 | 3.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,688.5 | 490.5 | 3.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,170.5 | 1,211.5 | 3.44× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,528.5 | 444.0 | 3.44× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,565.3 | 454.2 | 3.45× faster |
| Array method: min | 3 elements | 543.0 | 157.5 | 3.45× faster |
| in-place bitwise or | 1,024 elements | 1,141.5 | 330.5 | 3.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,241.0 | 1,225.0 | 3.46× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 832.0 | 240.0 | 3.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,991.0 | 1,438.5 | 3.47× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,750.5 | 1,367.5 | 3.47× faster |
| sin out | 512 elements | 3,971.6 | 1,141.9 | 3.48× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,162.0 | 1,196.0 | 3.48× faster |
| Output reuse: argmax | 8 × 3, float64 | 920.4 | 264.1 | 3.49× faster |
| integer operator.positive | 1,024 elements, int64 | 631.9 | 181.3 | 3.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,692.0 | 485.0 | 3.49× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,654.0 | 5,633.0 | 3.49× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,288.5 | 369.0 | 3.49× faster |
| ix  | 1,024 elements | 1,854.4 | 530.5 | 3.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,677.5 | 479.5 | 3.50× faster |
| all | 1,024 elements | 2,193.8 | 626.8 | 3.50× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,040.5 | 6,002.0 | 3.51× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,319.5 | 1,232.0 | 3.51× faster |
| rollaxis | 16 × 64 | 617.9 | 176.2 | 3.51× faster |
| Output reuse: argmin | 8 × 3, float64 | 914.8 | 260.8 | 3.51× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,779.0 | 1,076.6 | 3.51× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,850.0 | 1,666.5 | 3.51× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,037.8 | 865.3 | 3.51× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,559.5 | 444.0 | 3.51× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,981.8 | 564.0 | 3.51× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,447.5 | 1,265.5 | 3.51× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,902.3 | 541.2 | 3.51× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,430.3 | 2,112.1 | 3.52× faster |
| rollaxis | 1 × 3 | 619.8 | 176.1 | 3.52× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,771.0 | 1,355.0 | 3.52× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,386.3 | 677.7 | 3.52× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,864.0 | 1,664.5 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,349.5 | 3,788.5 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,307.0 | 3,771.0 | 3.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,232.0 | 3,744.0 | 3.53× faster |
| Array method: any | 3 elements | 1,150.9 | 325.6 | 3.53× faster |
| int64 | scalar 3 | 289.4 | 81.8 | 3.54× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,866.0 | 1,655.5 | 3.54× faster |
| int64 | scalar 1,024 | 289.6 | 81.5 | 3.55× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,868.0 | 1,087.9 | 3.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,679.0 | 471.5 | 3.56× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,432.0 | 5,454.5 | 3.56× faster |
| intp | scalar 1,024 | 291.1 | 81.7 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,240.5 | 3,433.5 | 3.57× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,101.0 | 868.8 | 3.57× faster |
| rad2deg | 1,024 elements | 1,746.2 | 488.7 | 3.57× faster |
| sin | 1,024 elements | 6,831.0 | 1,910.3 | 3.58× faster |
| Arguments: unique equal nan | 512 elements | 11,870.5 | 3,318.9 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,523.5 | 3,496.0 | 3.58× faster |
| degrees | 1,024 elements | 1,763.0 | 491.9 | 3.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,983.5 | 1,667.0 | 3.59× faster |
| Arguments: index range | 8 × 3, float64 | 2,316.1 | 644.5 | 3.59× faster |
| linspace: retstep=True | 512 samples | 5,170.3 | 1,437.9 | 3.60× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 813.8 | 226.2 | 3.60× faster |
| cross | 1,024 × 3 | 23,108.3 | 6,418.9 | 3.60× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,716.0 | 6,030.5 | 3.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,094.5 | 1,136.0 | 3.60× faster |
| intp | scalar 3 | 291.3 | 80.8 | 3.61× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,539.5 | 427.0 | 3.61× faster |
| Output reuse: cos | 512 × 3, float64 | 10,679.7 | 2,960.3 | 3.61× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,428.0 | 1,227.0 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,895.0 | 3,293.5 | 3.61× faster |
| ix  | 3 elements | 1,864.4 | 516.0 | 3.61× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,154.5 | 5,578.0 | 3.61× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,416.4 | 1,774.5 | 3.62× faster |
| cos | 1,024 elements | 7,589.9 | 2,098.6 | 3.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,979.0 | 1,376.5 | 3.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,603.0 | 1,820.0 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,796.0 | 3,526.0 | 3.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,652.0 | 455.0 | 3.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,950.0 | 1,084.5 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,810.5 | 3,514.0 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,800.0 | 3,233.0 | 3.65× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,876.0 | 1,334.5 | 3.65× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,747.5 | 7,588.5 | 3.66× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,441.5 | 1,213.5 | 3.66× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,293.5 | 353.0 | 3.66× faster |
| outer | 1,024 elements | 11,370.8 | 3,093.6 | 3.68× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,728.5 | 1,558.5 | 3.68× faster |
| take | 3 elements | 896.4 | 243.4 | 3.68× faster |
| expand dims | 1,024 elements | 1,246.9 | 338.4 | 3.68× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,256.0 | 6,032.0 | 3.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,600.0 | 3,410.5 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,237.5 | 3,843.0 | 3.70× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 840.5 | 226.8 | 3.71× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,186.4 | 320.1 | 3.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,813.0 | 1,567.5 | 3.71× faster |
| Output reuse: sum | 512 × 3, float64 | 9,100.1 | 2,453.0 | 3.71× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,188.3 | 320.3 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,636.5 | 3,402.5 | 3.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,776.1 | 1,016.6 | 3.71× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 763.5 | 205.3 | 3.72× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,771.0 | 3,154.0 | 3.73× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,609.5 | 431.0 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,720.5 | 3,131.5 | 3.74× faster |
| Output reuse: sin | 512 × 3, float64 | 10,261.2 | 2,741.4 | 3.74× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,314.5 | 350.0 | 3.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,857.5 | 1,823.5 | 3.76× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,772.5 | 5,779.0 | 3.77× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 858.6 | 227.6 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,177.0 | 3,749.5 | 3.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,656.5 | 438.0 | 3.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,839.0 | 1,013.7 | 3.79× faster |
| hstack | 1,024 elements | 2,008.8 | 529.9 | 3.79× faster |
| 2D vector addition | indexed row, tuple as right operand | 846.0 | 222.8 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,513.5 | 398.0 | 3.80× faster |
| 2D vector addition | indexed row, tuple as left operand | 856.8 | 225.2 | 3.80× faster |
| identity | 2 × 2 | 1,388.5 | 363.5 | 3.82× faster |
| expand dims | 3 elements | 1,240.4 | 323.7 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,466.5 | 3,774.5 | 3.83× faster |
| ravel multi index | 3 elements | 993.2 | 258.5 | 3.84× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,755.7 | 716.9 | 3.84× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,498.5 | 389.5 | 3.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,679.5 | 436.0 | 3.85× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,373.0 | 1,392.5 | 3.86× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,270.5 | 1,361.5 | 3.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,368.0 | 3,704.0 | 3.88× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 872.1 | 224.8 | 3.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,177.5 | 3,138.0 | 3.88× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 880.9 | 226.7 | 3.89× faster |
| Output reuse: tan | 512 × 3, float64 | 11,131.9 | 2,862.4 | 3.89× faster |
| argwhere | 1,024 elements | 5,309.9 | 1,362.8 | 3.90× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,607.5 | 411.5 | 3.91× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,957.5 | 1,268.0 | 3.91× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 849.1 | 217.1 | 3.91× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,665.5 | 3,492.0 | 3.91× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,010.9 | 513.5 | 3.92× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,134.0 | 544.5 | 3.92× faster |
| 3D vector addition | indexed row, tuple as left operand | 890.0 | 227.0 | 3.92× faster |
| stack | 3 elements | 1,917.3 | 488.8 | 3.92× faster |
| Array protocol: iter | 3 int64 elements | 602.8 | 153.5 | 3.93× faster |
| Arguments: searchsorted right | 8 elements | 974.5 | 248.1 | 3.93× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 889.4 | 226.0 | 3.94× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 873.4 | 221.3 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,523.0 | 3,423.0 | 3.95× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,941.7 | 1,756.0 | 3.95× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,346.0 | 340.0 | 3.96× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,855.5 | 1,731.0 | 3.96× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,493.1 | 882.0 | 3.96× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 872.9 | 219.8 | 3.97× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,496.5 | 376.5 | 3.97× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 878.8 | 220.7 | 3.98× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,886.5 | 1,223.5 | 3.99× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,995.5 | 1,249.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,991.0 | 1,247.5 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,583.0 | 3,393.5 | 4.00× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,138.5 | 284.2 | 4.01× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,170.5 | 3,037.5 | 4.01× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,836.5 | 1,454.5 | 4.01× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,017.5 | 1,499.5 | 4.01× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,328.5 | 1,078.5 | 4.01× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,518.0 | 627.0 | 4.02× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,175.0 | 1,038.5 | 4.02× faster |
| 3D vector addition | indexed row, tuple as right operand | 897.0 | 223.1 | 4.02× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,132.0 | 1,025.0 | 4.03× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 885.5 | 218.9 | 4.05× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 898.9 | 222.0 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,588.0 | 3,347.0 | 4.06× faster |
| amin | 1,024 elements | 1,475.9 | 363.2 | 4.06× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,934.0 | 1,455.5 | 4.08× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,385.0 | 1,075.0 | 4.08× faster |
| Output reuse: std | 512 × 3, float64 | 29,762.9 | 7,273.2 | 4.09× faster |
| full like | 3 elements | 864.6 | 211.2 | 4.09× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,176.3 | 287.2 | 4.10× faster |
| identity | 32 × 32 | 1,861.6 | 454.2 | 4.10× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,743.9 | 2,376.1 | 4.10× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,670.5 | 648.5 | 4.12× faster |
| tan | 1,024 elements | 8,096.6 | 1,964.0 | 4.12× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,163.3 | 281.3 | 4.14× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,803.9 | 435.6 | 4.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,619.0 | 2,802.0 | 4.15× faster |
| determinant | 32 × 32 | 9,621.4 | 2,319.2 | 4.15× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,581.0 | 2,789.5 | 4.15× faster |
| linalg.det | 32 × 32 | 9,701.7 | 2,317.6 | 4.19× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,869.1 | 2,356.3 | 4.19× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,028.0 | 1,435.5 | 4.20× faster |
| amax | 1,024 elements | 1,457.4 | 346.9 | 4.20× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,566.4 | 3,227.5 | 4.20× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,235.5 | 531.5 | 4.21× faster |
| full | 3 elements | 706.6 | 166.9 | 4.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,631.5 | 1,565.0 | 4.24× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,649.0 | 625.0 | 4.24× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,469.0 | 582.5 | 4.24× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,526.5 | 594.5 | 4.25× faster |
| clip | 1,024 elements | 2,382.2 | 559.2 | 4.26× faster |
| broadcast shapes | 3 elements | 1,157.5 | 271.7 | 4.26× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,605.5 | 609.0 | 4.28× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,356.0 | 549.6 | 4.29× faster |
| broadcast shapes | 1,024 elements | 1,163.0 | 271.3 | 4.29× faster |
| repeat | 3 elements | 837.2 | 195.1 | 4.29× faster |
| fabs | 1,024 elements | 1,763.1 | 410.3 | 4.30× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,574.5 | 599.0 | 4.30× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,654.5 | 617.5 | 4.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,647.0 | 615.5 | 4.30× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 677.0 | 157.2 | 4.31× faster |
| Output reuse: var | 512 × 3, float64 | 29,290.6 | 6,793.0 | 4.31× faster |
| unique: return index | 512 elements | 15,253.4 | 3,533.8 | 4.32× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 685.5 | 158.6 | 4.32× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,833.0 | 423.6 | 4.33× faster |
| Array method: any | 1,024 elements | 1,427.3 | 329.7 | 4.33× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,870.9 | 432.1 | 4.33× faster |
| Arguments: std correction | 512 × 3, float64 | 30,079.9 | 6,944.1 | 4.33× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,132.9 | 6,936.4 | 4.34× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,507.6 | 7,018.1 | 4.35× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,938.0 | 1,595.5 | 4.35× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,557.5 | 586.5 | 4.36× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,317.0 | 531.0 | 4.36× faster |
| positive | 1,024 elements | 830.4 | 189.9 | 4.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,446.5 | 558.0 | 4.38× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,808.0 | 1,550.0 | 4.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,675.0 | 1,291.5 | 4.39× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 798.0 | 181.5 | 4.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,575.5 | 583.0 | 4.42× faster |
| Arguments: var correction | 512 × 3, float64 | 29,103.8 | 6,586.5 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,434.0 | 549.5 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,668.5 | 601.5 | 4.44× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,410.0 | 542.5 | 4.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,407.5 | 541.5 | 4.45× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,425.8 | 6,618.4 | 4.45× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,423.5 | 1,219.0 | 4.45× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,607.0 | 585.5 | 4.45× faster |
| 2D vector addition | existing row, tuple as left operand | 673.8 | 151.1 | 4.46× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,598.0 | 582.0 | 4.46× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,685.5 | 601.0 | 4.47× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,333.0 | 6,556.4 | 4.47× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,528.0 | 565.0 | 4.47× faster |
| meshgrid | two 32-element vectors | 11,856.1 | 2,649.1 | 4.48× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,512.5 | 561.0 | 4.48× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,847.7 | 1,975.1 | 4.48× faster |
| where | 3 elements | 833.3 | 186.0 | 4.48× faster |
| interp | 1,024 elements | 7,298.9 | 1,627.4 | 4.49× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,605.0 | 580.5 | 4.49× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,393.5 | 532.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,524.0 | 560.5 | 4.50× faster |
| broadcast to | 1,024 elements | 2,074.1 | 460.1 | 4.51× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,836.5 | 629.0 | 4.51× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,437.0 | 540.0 | 4.51× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,674.5 | 1,921.1 | 4.52× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,627.0 | 581.5 | 4.52× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,459.5 | 323.0 | 4.52× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,482.0 | 548.0 | 4.53× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,805.8 | 398.3 | 4.53× faster |
| vecdot | 3 elements | 689.2 | 152.0 | 4.53× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,563.0 | 565.0 | 4.54× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,748.0 | 605.5 | 4.54× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 680.3 | 149.6 | 4.55× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,100.2 | 680.9 | 4.55× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,332.5 | 511.5 | 4.56× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,525.0 | 553.5 | 4.56× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,534.5 | 555.5 | 4.56× faster |
| Output reuse: mean | 512 × 3, float64 | 11,682.7 | 2,559.2 | 4.56× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,127.9 | 2,656.6 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,617.5 | 572.5 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,655.0 | 580.5 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,522.0 | 551.0 | 4.58× faster |
| 2D vector subtraction | existing row, tuple as left operand | 697.6 | 151.9 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,829.0 | 1,266.0 | 4.60× faster |
| broadcast to | 3 elements | 2,117.0 | 459.3 | 4.61× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,639.0 | 572.5 | 4.61× faster |
| ravel multi index | 1,024 elements | 5,836.4 | 1,263.4 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,627.0 | 1,217.0 | 4.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,670.5 | 576.5 | 4.63× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,729.0 | 589.0 | 4.63× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,499.7 | 754.7 | 4.64× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,467.5 | 532.0 | 4.64× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,582.2 | 771.5 | 4.64× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 701.7 | 151.1 | 4.64× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,732.0 | 588.0 | 4.65× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,807.0 | 604.0 | 4.65× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,016.5 | 1,289.5 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,409.5 | 516.0 | 4.67× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 705.3 | 151.0 | 4.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,883.5 | 1,045.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,477.0 | 529.5 | 4.68× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,572.5 | 549.5 | 4.68× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,505.0 | 535.0 | 4.68× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,921.3 | 410.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,577.5 | 550.0 | 4.69× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,981.0 | 1,061.5 | 4.69× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,513.5 | 535.0 | 4.70× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,373.0 | 505.0 | 4.70× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,093.5 | 1,296.5 | 4.70× faster |
| 2D vector subtraction | existing row, tuple as right operand | 689.7 | 146.4 | 4.71× faster |
| 2D vector addition | existing row, tuple as right operand | 696.4 | 147.3 | 4.73× faster |
| 3D vector addition | existing row, tuple as left operand | 724.4 | 153.0 | 4.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 699.0 | 147.5 | 4.74× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,686.7 | 1,619.9 | 4.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,540.5 | 535.0 | 4.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,949.4 | 620.4 | 4.75× faster |
| 3D vector subtraction | existing row, tuple as left operand | 727.4 | 152.9 | 4.76× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,296.4 | 1,109.3 | 4.77× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,405.0 | 502.5 | 4.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,566.0 | 536.0 | 4.79× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,470.0 | 307.0 | 4.79× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,337.3 | 1,113.6 | 4.79× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,562.0 | 534.0 | 4.80× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,726.5 | 1,193.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,510.0 | 523.0 | 4.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,970.0 | 1,243.5 | 4.80× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,761.0 | 574.5 | 4.81× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 733.1 | 152.4 | 4.81× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,306.0 | 478.5 | 4.82× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,542.5 | 527.5 | 4.82× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,389.5 | 495.5 | 4.82× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,737.0 | 567.0 | 4.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 29,104.5 | 6,026.5 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,885.0 | 595.5 | 4.84× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,516.0 | 519.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,141.0 | 1,265.0 | 4.85× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,393.5 | 493.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,706.5 | 557.0 | 4.86× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,516.9 | 723.6 | 4.86× faster |
| 3D vector subtraction | existing row, tuple as right operand | 718.2 | 147.7 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,691.5 | 553.5 | 4.86× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 29,007.0 | 5,960.5 | 4.87× faster |
| matmul | 3 elements | 779.2 | 160.0 | 4.87× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,496.0 | 1,128.5 | 4.87× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,604.0 | 534.5 | 4.87× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,766.5 | 1,183.0 | 4.87× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,255.0 | 462.5 | 4.88× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,050.8 | 625.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,536.5 | 1,134.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,789.0 | 1,185.0 | 4.89× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,538.0 | 519.5 | 4.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,778.5 | 1,182.5 | 4.89× faster |
| interp.unordered | 1,024 elements | 61,111.5 | 12,488.7 | 4.89× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,606.0 | 532.5 | 4.89× faster |
| 3D vector addition | existing row, tuple as right operand | 728.2 | 148.6 | 4.90× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,454.5 | 500.5 | 4.90× faster |
| outer | 3 elements | 1,671.6 | 340.5 | 4.91× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,722.5 | 554.0 | 4.91× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,602.0 | 528.5 | 4.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,592.5 | 526.5 | 4.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,391.0 | 485.0 | 4.93× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 994.2 | 201.6 | 4.93× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,435.0 | 493.5 | 4.93× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,339.5 | 474.0 | 4.94× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 734.7 | 148.7 | 4.94× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,008.0 | 1,211.0 | 4.96× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,694.5 | 542.5 | 4.97× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,590.5 | 521.5 | 4.97× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,628.5 | 529.0 | 4.97× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,881.0 | 1,183.5 | 4.97× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,717.5 | 546.0 | 4.98× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,233.9 | 3,658.2 | 4.98× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,638.0 | 528.5 | 4.99× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,656.0 | 1,133.0 | 4.99× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,028.5 | 206.0 | 4.99× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,007.5 | 601.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,006.5 | 201.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,565.0 | 509.5 | 5.03× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,904.5 | 576.0 | 5.04× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,864.5 | 1,161.5 | 5.05× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,783.5 | 1,936.8 | 5.05× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,659.0 | 1,117.5 | 5.06× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,566.0 | 506.5 | 5.07× faster |
| Array method: sum | 3 elements | 518.5 | 102.1 | 5.08× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,714.6 | 533.7 | 5.09× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,624.3 | 712.5 | 5.09× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,483.0 | 488.0 | 5.09× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,605.5 | 510.5 | 5.10× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,280.0 | 1,034.0 | 5.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,416.0 | 1,058.5 | 5.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,039.0 | 203.0 | 5.12× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,490.5 | 486.5 | 5.12× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,595.5 | 506.5 | 5.12× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,404.5 | 468.5 | 5.13× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,510.0 | 489.0 | 5.13× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,341.0 | 5,130.4 | 5.13× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,747.8 | 534.8 | 5.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,594.0 | 504.5 | 5.14× faster |
| array split | 1,024 elements | 5,797.9 | 1,125.4 | 5.15× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,092.0 | 211.0 | 5.18× faster |
| array | 1,024 elements | 30,130.6 | 5,812.6 | 5.18× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,799.0 | 539.0 | 5.19× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,739.0 | 527.0 | 5.20× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,237.0 | 4,662.5 | 5.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,287.5 | 247.5 | 5.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,572.0 | 1,261.0 | 5.21× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,130.3 | 1,943.2 | 5.21× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,573.5 | 493.5 | 5.21× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,675.5 | 513.0 | 5.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,422.5 | 1,039.0 | 5.22× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,441.5 | 276.0 | 5.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,007.0 | 575.5 | 5.23× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,410.0 | 461.0 | 5.23× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,060.5 | 4,777.5 | 5.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,805.0 | 533.5 | 5.26× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,608.5 | 495.5 | 5.26× faster |
| split | 1,024 elements | 6,440.6 | 1,221.2 | 5.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,098.0 | 208.0 | 5.28× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,926.0 | 554.1 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,651.0 | 501.0 | 5.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,609.5 | 493.0 | 5.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,779.0 | 525.0 | 5.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,647.5 | 500.0 | 5.29× faster |
| zeros like: dtype=bool | 8 elements | 1,054.4 | 198.2 | 5.32× faster |
| linspace | 1,024 elements | 5,305.2 | 996.8 | 5.32× faster |
| arctan2 | 1,024 elements | 16,672.8 | 3,129.2 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,528.5 | 474.5 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,568.5 | 481.0 | 5.34× faster |
| Array method: mean | 1,024 elements | 2,297.9 | 430.2 | 5.34× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,537.5 | 474.5 | 5.35× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,699.0 | 504.5 | 5.35× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,314.5 | 245.5 | 5.35× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,459.5 | 272.5 | 5.36× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,688.0 | 501.5 | 5.36× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,316.0 | 245.5 | 5.36× faster |
| sinh | 1,024 elements | 13,896.6 | 2,592.3 | 5.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,036.0 | 1,121.5 | 5.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,575.5 | 478.0 | 5.39× faster |
| array split | 3 elements | 5,024.0 | 931.3 | 5.39× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,115.0 | 948.0 | 5.40× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,497.5 | 277.5 | 5.40× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,287.5 | 238.0 | 5.41× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,707.0 | 500.0 | 5.41× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,443.5 | 1,005.0 | 5.42× faster |
| Array protocol: repr | 1,024 int64 elements | 29,650.6 | 5,469.5 | 5.42× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,410.2 | 443.5 | 5.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,114.5 | 1,123.0 | 5.44× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,032.5 | 556.5 | 5.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,032.5 | 1,104.5 | 5.46× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,846.0 | 521.0 | 5.46× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,664.0 | 486.5 | 5.48× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,314.5 | 240.0 | 5.48× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,318.5 | 240.5 | 5.48× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 43,880.5 | 8,001.5 | 5.48× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,302.5 | 237.5 | 5.48× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,141.5 | 937.0 | 5.49× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,739.0 | 498.5 | 5.49× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,695.0 | 489.5 | 5.51× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,644.0 | 1,568.6 | 5.51× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,328.8 | 784.5 | 5.52× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,308.0 | 237.0 | 5.52× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,865.0 | 518.5 | 5.53× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,892.0 | 521.5 | 5.55× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,628.5 | 473.5 | 5.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,182.5 | 1,110.5 | 5.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,704.5 | 485.0 | 5.58× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,317.0 | 236.0 | 5.58× faster |
| Arguments: interp period | 8 elements | 9,468.9 | 1,696.2 | 5.58× faster |
| around | 3 elements | 964.5 | 172.5 | 5.59× faster |
| zeros like: dtype=bool | 512 elements | 1,123.7 | 200.9 | 5.59× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,744.5 | 490.5 | 5.60× faster |
| zeros like: dtype=int | 8 elements | 1,055.4 | 188.2 | 5.61× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,779.6 | 495.5 | 5.61× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,794.0 | 7,269.0 | 5.61× faster |
| argsort | 3 elements, non-monotonic | 1,134.7 | 201.6 | 5.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,894.0 | 513.5 | 5.64× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,378.0 | 244.0 | 5.65× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,818.0 | 498.5 | 5.65× faster |
| split | 3 elements | 5,799.6 | 1,025.3 | 5.66× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,667.0 | 471.0 | 5.66× faster |
| zeros like: dtype=float | 8 elements | 1,061.2 | 186.9 | 5.68× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,766.0 | 487.0 | 5.68× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,465.6 | 258.0 | 5.68× faster |
| meshgrid | two 3-element vectors | 10,756.4 | 1,892.7 | 5.68× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,905.5 | 511.0 | 5.69× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,421.5 | 250.0 | 5.69× faster |
| searchsorted | 3 elements | 912.0 | 160.2 | 5.69× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,928.5 | 513.5 | 5.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,782.5 | 486.5 | 5.72× faster |
| integer operator.matmul | 3 elements, int64 | 792.2 | 138.5 | 5.72× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,057.0 | 3,663.0 | 5.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,475.5 | 429.5 | 5.76× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,151.0 | 719.7 | 5.77× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,551.5 | 441.5 | 5.78× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,703.0 | 467.0 | 5.79× faster |
| zeros like: dtype=float | 512 elements | 1,303.6 | 223.9 | 5.82× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,128.0 | 193.0 | 5.84× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,946.5 | 504.0 | 5.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,793.5 | 477.5 | 5.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,599.5 | 444.0 | 5.85× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,780.5 | 473.5 | 5.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,899.0 | 488.5 | 5.93× faster |
| zeros like: dtype=int | 512 elements | 1,301.4 | 218.1 | 5.97× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,656.0 | 444.0 | 5.98× faster |
| inner | 3 elements | 701.7 | 117.2 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,026.5 | 839.0 | 5.99× faster |
| interp.periodic | 3 elements | 9,206.3 | 1,534.9 | 6.00× faster |
| argmax | 3 elements | 895.2 | 148.9 | 6.01× faster |
| argmin | 3 elements | 902.8 | 149.3 | 6.05× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,065.6 | 3,317.8 | 6.05× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,409.8 | 893.5 | 6.05× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,410.0 | 397.5 | 6.06× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,032.0 | 499.4 | 6.07× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,272.9 | 11,218.3 | 6.09× faster |
| in-place left shift | 3 elements | 864.5 | 142.0 | 6.09× faster |
| in-place bitwise or | 3 elements | 848.5 | 139.0 | 6.10× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,504.5 | 410.0 | 6.11× faster |
| in-place bitwise and | 3 elements | 855.5 | 140.0 | 6.11× faster |
| isclose | 1,024 elements | 17,180.3 | 2,805.5 | 6.12× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,992.5 | 11,229.1 | 6.14× faster |
| std | 1,024 elements | 11,118.3 | 1,808.5 | 6.15× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,900.0 | 795.5 | 6.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.5 | 405.5 | 6.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,209.8 | 3,256.0 | 6.21× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,440.0 | 393.0 | 6.21× faster |
| Array method: all | 3 elements | 1,087.9 | 172.7 | 6.30× faster |
| in-place bitwise xor | 3 elements | 882.5 | 140.0 | 6.30× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,203.4 | 349.0 | 6.31× faster |
| 2D vector cross product | pre-existing rows | 444.2 | 70.3 | 6.32× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,597.0 | 411.0 | 6.32× faster |
| operator.matmul | 3 elements | 797.3 | 126.0 | 6.33× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,211.0 | 979.2 | 6.34× faster |
| ptp | 3 elements | 1,936.4 | 305.1 | 6.35× faster |
| hstack | 3 elements | 1,227.8 | 193.3 | 6.35× faster |
| in-place right shift | 3 elements | 909.0 | 141.5 | 6.42× faster |
| Array method: mean | 3 elements | 1,908.5 | 295.9 | 6.45× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,055.0 | 3,540.8 | 6.51× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,731.9 | 9,460.7 | 6.53× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,758.2 | 267.9 | 6.56× faster |
| sum | 1,024 elements | 1,552.8 | 236.4 | 6.57× faster |
| ones like | 3 elements | 1,059.5 | 160.0 | 6.62× faster |
| tile | 1,024 elements | 2,886.3 | 432.9 | 6.67× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,957.6 | 9,395.1 | 6.70× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,833.8 | 5,427.7 | 6.79× faster |
| allclose | 1,024 elements | 19,233.6 | 2,832.1 | 6.79× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,060.5 | 597.5 | 6.80× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,021.0 | 586.0 | 6.86× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,004.0 | 581.0 | 6.89× faster |
| round | 3 elements | 904.5 | 130.7 | 6.92× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,429.5 | 204.0 | 7.01× faster |
| linspace: dtype=int64 | 8 samples | 5,533.9 | 788.6 | 7.02× faster |
| cumsum | 3 elements | 1,257.0 | 179.1 | 7.02× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,240.3 | 176.5 | 7.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,898.0 | 1,686.5 | 7.05× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,459.2 | 625.2 | 7.13× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,893.2 | 402.2 | 7.19× faster |
| indices | 2 × 2 | 2,234.3 | 309.7 | 7.21× faster |
| zeros like | 1,024 elements | 1,283.7 | 177.7 | 7.22× faster |
| Output reuse: sum | 8 × 3, float64 | 1,959.9 | 269.0 | 7.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,768.5 | 2,163.5 | 7.29× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,838.6 | 933.4 | 7.33× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,796.9 | 245.0 | 7.33× faster |
| ones | 3 elements | 790.0 | 107.1 | 7.38× faster |
| Arguments: unique options | 512 elements | 32,495.4 | 4,396.5 | 7.39× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,317.0 | 4,484.1 | 7.43× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,899.4 | 253.0 | 7.51× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,469.5 | 327.5 | 7.54× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,801.6 | 238.8 | 7.54× faster |
| isneginf | 3 elements | 1,250.5 | 164.1 | 7.62× faster |
| Output reuse: prod | 8 × 3, float64 | 1,846.0 | 241.3 | 7.65× faster |
| clip | 3 elements | 1,733.5 | 226.3 | 7.66× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,553.0 | 2,024.0 | 7.68× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,628.0 | 599.5 | 7.72× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,480.0 | 321.0 | 7.73× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,542.5 | 328.0 | 7.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,196.0 | 411.0 | 7.78× faster |
| random.uniform | 3 elements | 1,677.4 | 214.7 | 7.81× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,553.0 | 579.9 | 7.85× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,266.6 | 1,680.4 | 7.89× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,627.3 | 586.0 | 7.90× faster |
| diagflat | 32 elements | 4,203.2 | 529.9 | 7.93× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,491.5 | 312.0 | 7.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,701.5 | 338.0 | 7.99× faster |
| nansum | 1,024 elements, finite/NaN | 7,173.1 | 888.2 | 8.08× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,734.5 | 337.5 | 8.10× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,432.7 | 176.3 | 8.13× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,317.0 | 284.5 | 8.14× faster |
| zeros like | 3 elements | 937.5 | 115.1 | 8.15× faster |
| Output reuse: amax | 8 × 3, float64 | 2,148.2 | 263.2 | 8.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,467.0 | 302.0 | 8.17× faster |
| Output reuse: amin | 8 × 3, float64 | 2,171.3 | 265.0 | 8.19× faster |
| 2D vector dot product | pre-existing rows | 564.0 | 68.3 | 8.26× faster |
| 3D vector dot product | pre-existing rows | 567.7 | 68.6 | 8.28× faster |
| mean | 1,024 elements | 2,516.7 | 303.4 | 8.29× faster |
| dot | 3 elements | 567.7 | 68.3 | 8.31× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,889.4 | 586.0 | 8.34× faster |
| Output reuse: amin | 512 × 3, float64 | 18,968.6 | 2,263.5 | 8.38× faster |
| Output reuse: amax | 512 × 3, float64 | 18,937.7 | 2,248.4 | 8.42× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,802.0 | 331.0 | 8.47× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,591.5 | 303.0 | 8.55× faster |
| diagflat | 3 elements | 3,698.2 | 432.2 | 8.56× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,408.0 | 280.0 | 8.60× faster |
| any | 3 elements | 1,807.4 | 209.3 | 8.64× faster |
| Output reuse: all | 8 × 3, float64 | 2,069.3 | 239.5 | 8.64× faster |
| unique: return index | 8 elements | 5,068.5 | 585.0 | 8.66× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,608.5 | 301.0 | 8.67× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,042.5 | 3,439.0 | 8.74× faster |
| linspace: dtype=float64 | 8 samples | 4,794.3 | 547.4 | 8.76× faster |
| prod | 3 elements | 1,308.7 | 149.2 | 8.77× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,870.6 | 211.8 | 8.83× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,976.1 | 2,243.8 | 8.90× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,571.1 | 176.3 | 8.91× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,582.5 | 289.5 | 8.92× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,767.0 | 309.5 | 8.94× faster |
| Output reuse: any | 8 × 3, float64 | 2,099.4 | 232.3 | 9.04× faster |
| determinant | 3 × 3 | 2,366.8 | 261.8 | 9.04× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,898.4 | 2,200.3 | 9.04× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,624.1 | 2,273.2 | 9.07× faster |
| linalg.det | 3 × 3 | 2,382.5 | 262.0 | 9.09× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,035.5 | 550.7 | 9.14× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,222.5 | 2,206.4 | 9.17× faster |
| squared length | 3 elements | 601.4 | 65.1 | 9.24× faster |
| linspace: dtype=bool | 8 samples | 5,197.1 | 560.6 | 9.27× faster |
| 2D vector squared length | pre-existing rows | 606.2 | 65.3 | 9.28× faster |
| 3D vector squared length | pre-existing rows | 608.7 | 65.5 | 9.29× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,180.5 | 555.2 | 9.33× faster |
| cumprod | 3 elements | 1,263.0 | 135.2 | 9.34× faster |
| isposinf | 3 elements | 1,542.9 | 163.3 | 9.45× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,782.3 | 187.6 | 9.50× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,550.0 | 2,856.5 | 9.64× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,268.1 | 958.5 | 9.67× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,283.0 | 545.5 | 9.68× faster |
| Output reuse: all | 512 × 3, float64 | 8,703.3 | 887.0 | 9.81× faster |
| Output reuse: prod | 512 × 3, float64 | 8,851.0 | 900.9 | 9.82× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,664.0 | 269.0 | 9.90× faster |
| any | 1,024 elements | 2,138.9 | 210.1 | 10.18× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,882.9 | 183.6 | 10.26× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,387.5 | 1,488.5 | 10.34× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,454.5 | 1,494.5 | 10.34× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,995.3 | 191.9 | 10.40× faster |
| linspace: endpoint=False | 8 samples | 4,020.8 | 379.3 | 10.60× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,013.9 | 279.8 | 10.77× faster |
| Output reuse: any | 512 × 3, float64 | 7,965.3 | 730.7 | 10.90× faster |
| amin | 3 elements | 1,219.2 | 111.4 | 10.94× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,790.7 | 345.1 | 10.98× faster |
| linspace: retstep=True | 8 samples | 4,492.8 | 407.8 | 11.02× faster |
| amax | 3 elements | 1,225.2 | 111.2 | 11.02× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,006.1 | 269.8 | 11.14× faster |
| sum | 3 elements | 1,240.6 | 110.4 | 11.24× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,830.9 | 340.0 | 11.27× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,211.0 | 191.8 | 11.53× faster |
| nansum | 3 elements, finite/NaN | 3,529.5 | 304.7 | 11.58× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,087.2 | 259.6 | 11.89× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,371.9 | 1,368.8 | 11.96× faster |
| mean | 3 elements | 2,156.7 | 179.8 | 11.99× faster |
| tile | 3 elements | 2,317.7 | 192.8 | 12.02× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,130.5 | 1,205.0 | 12.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,329.0 | 1,053.0 | 12.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,163.5 | 1,031.5 | 12.76× faster |
| roll | 1,024 elements | 6,571.8 | 513.9 | 12.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,515.5 | 1,211.5 | 12.81× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,283.0 | 1,016.0 | 13.07× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,404.7 | 20,819.0 | 13.08× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,809.0 | 2,198.5 | 13.10× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,975.5 | 2,041.5 | 13.21× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,927.0 | 974.5 | 13.27× faster |
| 3D vector squared distance | pre-existing rows | 1,004.1 | 75.1 | 13.37× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,961.5 | 1,027.5 | 13.59× faster |
| unique: axis=0, return counts | 512 × 2 | 196,134.2 | 14,387.1 | 13.63× faster |
| squared distance | 3 elements | 997.7 | 73.1 | 13.65× faster |
| 3D vector length (norm) | pre-existing rows | 1,076.0 | 78.7 | 13.67× faster |
| random.seed | seed value | 1,386.3 | 101.2 | 13.70× faster |
| 2D vector distance | pre-existing rows | 1,585.4 | 115.1 | 13.77× faster |
| linalg.norm | 3 elements | 1,083.3 | 78.5 | 13.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,436.0 | 1,045.5 | 13.81× faster |
| distance | 3 elements | 1,566.1 | 112.8 | 13.88× faster |
| argwhere | 3 elements | 1,992.8 | 143.3 | 13.91× faster |
| 3D vector distance | pre-existing rows | 1,586.8 | 112.8 | 14.07× faster |
| 2D vector squared distance | pre-existing rows | 1,011.8 | 71.9 | 14.07× faster |
| 2D vector length (norm) | pre-existing rows | 1,093.0 | 77.5 | 14.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,074.5 | 987.5 | 14.25× faster |
| unique: axis=0, return index | 512 × 2 | 206,023.4 | 14,260.6 | 14.45× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,862.0 | 4,209.4 | 14.46× faster |
| unravel index | 1,024 elements | 15,377.3 | 1,047.9 | 14.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,016.0 | 952.5 | 14.71× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,483.4 | 168.5 | 14.74× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,212.1 | 216.0 | 14.87× faster |
| random.randint | 3 elements | 4,183.6 | 280.1 | 14.94× faster |
| all | 3 elements | 1,795.0 | 119.8 | 14.98× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,670.5 | 4,044.3 | 15.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,074.5 | 336.5 | 15.08× faster |
| normalize | 3 elements | 1,790.1 | 118.1 | 15.16× faster |
| linspace | 3 elements | 4,143.7 | 269.7 | 15.36× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,717.7 | 14,926.8 | 15.39× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,761.1 | 4,005.0 | 15.42× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,536.0 | 4,085.2 | 15.55× faster |
| Output reuse: mean | 8 × 3, float64 | 4,210.4 | 270.0 | 15.59× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,686.9 | 4,046.7 | 15.74× faster |
| 3D vector normalization | pre-existing rows | 1,883.3 | 119.2 | 15.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,835.0 | 306.0 | 15.80× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,121.0 | 4,036.4 | 15.89× faster |
| roll | 3 elements | 5,889.3 | 369.9 | 15.92× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,274.9 | 4,010.4 | 16.03× faster |
| 2D vector normalization | pre-existing rows | 1,910.4 | 116.6 | 16.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,744.5 | 762.0 | 16.73× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,193.3 | 189.7 | 16.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,497.0 | 726.0 | 17.21× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,734.7 | 853.7 | 17.26× faster |
| Output reuse: std | 8 × 3, float64 | 10,714.1 | 620.1 | 17.28× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,775.3 | 3,575.3 | 17.28× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,956.2 | 3,581.6 | 17.30× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,624.5 | 724.5 | 17.43× faster |
| nanmin | 3 elements, finite/NaN | 2,458.7 | 139.7 | 17.60× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,452.6 | 3,546.5 | 17.61× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,941.0 | 3,538.3 | 17.79× faster |
| nanmax | 3 elements, finite/NaN | 2,424.1 | 134.9 | 17.97× faster |
| Output reuse: var | 8 × 3, float64 | 10,292.0 | 562.2 | 18.31× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,640.5 | 685.5 | 18.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,564.0 | 731.5 | 18.54× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,115.7 | 3,966.5 | 18.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,624.5 | 721.5 | 18.88× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,002.9 | 261.9 | 19.10× faster |
| unique: return counts | 8 elements | 9,687.5 | 494.4 | 19.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,696.0 | 694.0 | 19.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,512.5 | 682.5 | 19.80× faster |
| Arguments: unique equal nan | 8 elements | 9,246.4 | 457.6 | 20.21× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,010.2 | 2,818.2 | 20.94× faster |
| Array protocol: contains | 3 int64 elements | 1,453.0 | 68.2 | 21.30× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,602.2 | 479.8 | 22.10× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,499.2 | 858.0 | 22.73× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,096.5 | 485.2 | 22.87× faster |
| Arguments: var correction | 8 × 3, float64 | 10,383.7 | 448.3 | 23.16× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,148.5 | 523.0 | 23.23× faster |
| Arguments: unique options | 8 elements | 19,212.2 | 823.0 | 23.34× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,683.0 | 500.0 | 23.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,459.5 | 482.0 | 23.77× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,219.0 | 425.2 | 24.03× faster |
| Arguments: std correction | 8 × 3, float64 | 10,883.7 | 442.1 | 24.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,013.5 | 486.5 | 24.69× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,855.3 | 433.7 | 25.03× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,009.5 | 507.0 | 25.66× faster |
| isclose | 3 elements | 13,485.5 | 502.8 | 26.82× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,294.0 | 480.5 | 27.67× faster |
| unique | 3 elements | 7,498.0 | 270.5 | 27.72× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,832.4 | 2,053.8 | 28.16× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,282.1 | 2,035.5 | 28.63× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,667.5 | 508.0 | 28.87× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,333.1 | 2,029.3 | 29.24× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,620.5 | 495.5 | 29.51× faster |
| std | 3 elements | 9,320.9 | 287.6 | 32.41× faster |
| allclose | 3 elements | 15,326.1 | 349.9 | 43.80× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,661.5 | 896.2 | 47.60× faster |
| unique: axis=0, return index | 8 × 2 | 33,631.0 | 658.4 | 51.08× faster |
| unique: axis=0, return counts | 8 × 2 | 39,571.2 | 676.7 | 58.48× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,123.2 | 865.9 | 60.20× faster |
| cross | 3 elements | 15,246.2 | 125.3 | 121.68× faster |
| 3D vector cross product | pre-existing rows | 15,294.2 | 124.2 | 123.14× faster |
| Array protocol: repr | 3 int64 elements | 18,857.1 | 100.8 | 187.07× faster |
| coplanar | 4 points | 20,536.6 | 68.2 | 301.12× faster |
| coplanar | 1,024 points | 1,181,239.6 | 2,323.4 | 508.41× faster |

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

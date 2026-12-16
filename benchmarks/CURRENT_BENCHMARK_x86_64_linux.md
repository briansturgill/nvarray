# nvarray full benchmark (x86_64, linux)

**2026-12-16 02:52 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1986/1997**
Median nvarray vs NumPy: **2.87× faster** · Average nvarray vs NumPy: **4.74× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| count nonzero **NumPy wins** | 1,024 elements | 785.4 | 1,105.2 | 1.41× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.0 | 87.8 | 1.06× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 596.0 | 628.4 | 1.05× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 596.2 | 628.4 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.0 | 87.4 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 82.4 | 86.7 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 82.9 | 85.8 | 1.03× slower |
| linalg.norm **NumPy wins** | 1,024 elements | 1,192.6 | 1,222.1 | 1.02× slower |
| integer operator.absolute **NumPy wins** | 1,024 elements, int64 | 617.1 | 621.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.5 | 47.6 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 46.8 | 46.8 | same speed |
| Output reuse: arctan | 8 × 3, float64 | 513.6 | 512.5 | 1.00× faster |
| unique | 1,024 elements | 10,310.9 | 10,221.8 | 1.01× faster |
| Output reuse: arcsin | 8 × 3, float64 | 525.2 | 516.9 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,578.5 | 22,074.1 | 1.02× faster |
| pow | 1,024 elements | 16,687.1 | 16,299.9 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 25,082.3 | 24,338.5 | 1.03× faster |
| divmod | 1,024 elements | 10,131.8 | 9,794.4 | 1.03× faster |
| power | 1,024 elements | 16,923.1 | 16,277.0 | 1.04× faster |
| integer maximum | 1,024 elements, int64 | 697.9 | 670.9 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,910.5 | 60,435.6 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,636.0 | 16,924.5 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,574.5 | 20,683.0 | 1.04× faster |
| fmin | 1,024 elements | 747.3 | 709.3 | 1.05× faster |
| normalize | 1,024 elements | 2,777.2 | 2,622.2 | 1.06× faster |
| fmin.different | 1,024 elements | 708.2 | 668.0 | 1.06× faster |
| Output reuse: trunc | 512 × 3, float64 | 756.8 | 710.4 | 1.07× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,268.1 | 2,118.1 | 1.07× faster |
| maximum | 1,024 elements | 712.5 | 659.5 | 1.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,186.5 | 26,064.0 | 1.08× faster |
| trunc | 1,024 elements | 638.2 | 589.9 | 1.08× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,953.7 | 3,650.2 | 1.08× faster |
| in-place mod | 1,024 elements | 9,119.5 | 8,393.5 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 71,180.5 | 65,231.9 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,715.3 | 2,482.4 | 1.09× faster |
| Array method: tolist | 1,024 elements | 13,898.5 | 12,661.2 | 1.10× faster |
| Array method: tobytes | 1,024 elements | 216.5 | 197.2 | 1.10× faster |
| Output reuse: square | 512 × 3, float64 | 752.3 | 682.7 | 1.10× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,303.1 | 2,089.3 | 1.10× faster |
| integer remainder | 1,024 elements, int64 | 8,352.8 | 7,570.8 | 1.10× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 870.0 | 788.5 | 1.10× faster |
| integer mod | 1,024 elements, int64 | 8,365.5 | 7,566.6 | 1.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,877.0 | 3,504.5 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 287.0 | 259.4 | 1.11× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,604.7 | 15,838.0 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.9 | 126.7 | 1.11× faster |
| Array method: tolist | 3 elements | 124.6 | 111.9 | 1.11× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,492.5 | 7,570.3 | 1.12× faster |
| add | 1,024 elements | 730.6 | 650.5 | 1.12× faster |
| pow | 3 elements | 414.5 | 368.7 | 1.12× faster |
| power | 3 elements | 414.4 | 368.6 | 1.12× faster |
| floor divide | 1,024 elements | 9,004.8 | 7,950.6 | 1.13× faster |
| integer operator.multiply | 1,024 elements, int64 | 859.1 | 758.2 | 1.13× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,968.5 | 3,501.0 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.4 | 119.7 | 1.14× faster |
| sign | 1,024 elements | 1,187.8 | 1,041.8 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 138.8 | 121.4 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.0 | 119.8 | 1.14× faster |
| fmax | 1,024 elements | 748.5 | 654.4 | 1.14× faster |
| mod | 1,024 elements | 8,268.3 | 7,226.4 | 1.14× faster |
| Array method: transpose | 3 elements | 238.7 | 206.4 | 1.16× faster |
| Array method: transpose | 1,024 elements | 237.0 | 204.8 | 1.16× faster |
| remainder | 1,024 elements | 8,389.6 | 7,236.9 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 143.1 | 123.2 | 1.16× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 885.0 | 760.0 | 1.16× faster |
| Output reuse: signbit | 512 × 3, float64 | 596.7 | 510.8 | 1.17× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,579.1 | 1,346.8 | 1.17× faster |
| mod | 3 elements | 392.9 | 334.6 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 177.0 | 150.6 | 1.18× faster |
| remainder | 3 elements | 393.4 | 334.2 | 1.18× faster |
| Output reuse: degrees | 8 × 3, float64 | 398.2 | 335.0 | 1.19× faster |
| isnan | 1,024 elements | 567.5 | 475.2 | 1.19× faster |
| round.decimals | 1,024 elements | 3,543.5 | 2,965.0 | 1.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,171.5 | 3,490.0 | 1.20× faster |
| around.decimals | 1,024 elements | 3,544.6 | 2,958.4 | 1.20× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 492.9 | 410.8 | 1.20× faster |
| trunc | 3 elements | 375.2 | 312.6 | 1.20× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,430.5 | 3,667.0 | 1.21× faster |
| logical xor | 1,024 elements | 1,592.5 | 1,308.2 | 1.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,845.5 | 3,149.0 | 1.22× faster |
| floor divide | 3 elements | 391.8 | 318.4 | 1.23× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 780.8 | 634.5 | 1.23× faster |
| Array method: tobytes | 3 elements | 106.7 | 86.5 | 1.23× faster |
| Array method: astype | 1,024 elements | 795.9 | 645.0 | 1.23× faster |
| integer minimum | 1,024 elements, int64 | 762.8 | 616.6 | 1.24× faster |
| minimum | 1,024 elements | 719.0 | 578.4 | 1.24× faster |
| integer add | 1,024 elements, int64 | 677.5 | 544.9 | 1.24× faster |
| square | 3 elements | 378.0 | 302.3 | 1.25× faster |
| Arguments: bincount weights | 512 elements | 1,063.4 | 849.9 | 1.25× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,607.5 | 2,871.5 | 1.26× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,316.9 | 1,047.1 | 1.26× faster |
| logical not | 1,024 elements | 1,070.0 | 849.5 | 1.26× faster |
| bitwise and | 1,024 elements | 676.8 | 537.1 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,149.7 | 2,490.9 | 1.26× faster |
| Output reuse: square | 8 × 3, float64 | 385.1 | 304.5 | 1.26× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,034.3 | 51,411.6 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,737.2 | 9,991.3 | 1.27× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,083.5 | 849.9 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,539.2 | 9,810.7 | 1.28× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 675.5 | 527.6 | 1.28× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,369.9 | 1,068.7 | 1.28× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,784.0 | 2,952.0 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,218.0 | 45,111.5 | 1.29× faster |
| Output reuse: trunc | 8 × 3, float64 | 387.7 | 299.2 | 1.30× faster |
| Output reuse: rint | 512 × 3, float64 | 750.2 | 578.2 | 1.30× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 895.0 | 689.0 | 1.30× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 899.5 | 691.0 | 1.30× faster |
| Output reuse: floor | 512 × 3, float64 | 757.2 | 580.2 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,738.8 | 9,745.7 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,579.5 | 6,544.5 | 1.31× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,280.9 | 976.9 | 1.31× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,430.5 | 1,090.8 | 1.31× faster |
| Array method: prod | 1,024 elements | 1,711.7 | 1,305.0 | 1.31× faster |
| divide | 1,024 elements | 941.7 | 717.7 | 1.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,588.0 | 3,496.5 | 1.31× faster |
| Output reuse: ceil | 512 × 3, float64 | 761.5 | 579.3 | 1.31× faster |
| Array method: reshape | 1,024 elements | 207.5 | 157.5 | 1.32× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,682.0 | 2,791.0 | 1.32× faster |
| true divide | 1,024 elements | 945.4 | 713.7 | 1.32× faster |
| integer true divide | 1,024 elements, int64 | 2,378.6 | 1,788.7 | 1.33× faster |
| sqrt | 1,024 elements | 1,148.7 | 861.3 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,712.5 | 6,525.0 | 1.34× faster |
| signbit | 1,024 elements | 539.3 | 402.5 | 1.34× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 986.0 | 734.5 | 1.34× faster |
| Arguments: astype dtype | 8 × 3, float64 | 363.1 | 269.9 | 1.35× faster |
| integer divide | 1,024 elements, int64 | 2,407.9 | 1,789.1 | 1.35× faster |
| Output reuse: divide | 512 × 3, float64 | 1,441.9 | 1,067.5 | 1.35× faster |
| Output reuse: isnan | 512 × 3, float64 | 627.5 | 464.2 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.7 | 116.6 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.8 | 115.4 | 1.36× faster |
| square | 1,024 elements | 640.4 | 469.5 | 1.36× faster |
| Output reuse: arccos | 8 × 3, float64 | 527.2 | 386.5 | 1.36× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,458.7 | 1,798.3 | 1.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,729.5 | 1,257.5 | 1.38× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,056.2 | 767.9 | 1.38× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,452.6 | 1,777.6 | 1.38× faster |
| integer multiply | 1,024 elements, int64 | 752.0 | 544.3 | 1.38× faster |
| isfinite | 1,024 elements | 601.5 | 435.2 | 1.38× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,899.0 | 2,820.5 | 1.38× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,875.5 | 1,352.0 | 1.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,354.0 | 6,020.0 | 1.39× faster |
| Output reuse: cos | 8 × 3, float64 | 522.2 | 376.1 | 1.39× faster |
| integer operator.add | 1,024 elements, int64 | 744.9 | 535.2 | 1.39× faster |
| Output reuse: sinh | 8 × 3, float64 | 716.0 | 513.4 | 1.39× faster |
| Output reuse: round | 512 × 3, float64 | 1,445.5 | 1,033.8 | 1.40× faster |
| squeeze | 1 × 3 | 284.2 | 202.5 | 1.40× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,295.4 | 3,765.1 | 1.41× faster |
| Array method: ravel | 3 elements | 139.6 | 99.1 | 1.41× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,969.0 | 3,527.0 | 1.41× faster |
| Array method: ravel | 1,024 elements | 139.6 | 99.0 | 1.41× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,594.5 | 1,130.0 | 1.41× faster |
| hypot | 1,024 elements | 9,065.3 | 6,406.3 | 1.42× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 965.5 | 679.5 | 1.42× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,996.5 | 3,513.5 | 1.42× faster |
| floor | 1,024 elements | 599.1 | 420.3 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,076.0 | 753.0 | 1.43× faster |
| Output reuse: floor divide | 8 × 3, float64 | 826.7 | 577.1 | 1.43× faster |
| Output reuse: tan | 8 × 3, float64 | 544.8 | 380.2 | 1.43× faster |
| ceil | 1,024 elements | 599.2 | 417.6 | 1.43× faster |
| Output reuse: isinf | 512 × 3, float64 | 658.1 | 458.4 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,352.0 | 937.5 | 1.44× faster |
| rint | 1,024 elements | 662.9 | 454.8 | 1.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,985.5 | 2,732.5 | 1.46× faster |
| Output reuse: sin | 8 × 3, float64 | 541.4 | 370.5 | 1.46× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 542.3 | 371.1 | 1.46× faster |
| concatenate | 1,024 elements | 1,014.9 | 694.2 | 1.46× faster |
| Output reuse: invert | 512 × 3, int64 | 631.0 | 430.1 | 1.47× faster |
| multiply | 1,024 elements | 773.3 | 525.7 | 1.47× faster |
| Array method: reshape | 3 elements | 207.4 | 140.4 | 1.48× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,916.5 | 6,029.5 | 1.48× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,729.4 | 2,519.2 | 1.48× faster |
| frombuffer.writable | 1,024 elements | 250.0 | 168.4 | 1.48× faster |
| float64 | scalar 1,024 | 134.1 | 90.3 | 1.49× faster |
| frombuffer.writable | 3 elements | 245.9 | 165.5 | 1.49× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,024.6 | 689.5 | 1.49× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,581.5 | 17,210.2 | 1.49× faster |
| atleast 1d | 1,024 elements | 244.3 | 164.2 | 1.49× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,662.0 | 3,131.5 | 1.49× faster |
| atleast 1d | 3 elements | 245.5 | 164.8 | 1.49× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,238.0 | 831.0 | 1.49× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,889.2 | 17,368.0 | 1.49× faster |
| sqrt out | 512 elements | 778.5 | 522.2 | 1.49× faster |
| subtract | 1,024 elements | 787.1 | 526.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,644.5 | 3,103.0 | 1.50× faster |
| float64 | scalar 3 | 134.5 | 89.8 | 1.50× faster |
| Output reuse: power | 8 × 3, float64 | 1,033.6 | 687.6 | 1.50× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,064.2 | 707.9 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,811.0 | 3,185.5 | 1.51× faster |
| Output reuse: isfinite | 512 × 3, float64 | 685.3 | 453.3 | 1.51× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,591.2 | 17,555.8 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,758.0 | 3,117.0 | 1.53× faster |
| Arguments: transpose axes | 512 × 3, float64 | 472.4 | 309.4 | 1.53× faster |
| Arguments: transpose axes | 8 × 3, float64 | 471.0 | 306.3 | 1.54× faster |
| less equal | 1,024 elements | 529.1 | 343.1 | 1.54× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,646.5 | 1,065.5 | 1.55× faster |
| zeros | 1,024 elements | 286.3 | 185.1 | 1.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,827.5 | 3,118.5 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,818.5 | 1,173.0 | 1.55× faster |
| operator.xor | 1,024 elements | 678.2 | 436.5 | 1.55× faster |
| Output reuse: abs | 512 × 3, float64 | 753.9 | 483.6 | 1.56× faster |
| integer negative | 1,024 elements, int64 | 533.9 | 342.4 | 1.56× faster |
| iterable | 3 elements | 131.6 | 83.6 | 1.57× faster |
| Output reuse: remainder | 8 × 3, float64 | 810.9 | 514.9 | 1.57× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,211.5 | 1,399.0 | 1.58× faster |
| frombuffer | 3 elements | 257.3 | 162.7 | 1.58× faster |
| concatenate | 3 elements | 586.7 | 370.9 | 1.58× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,075.0 | 2,570.0 | 1.59× faster |
| iterable | 1,024 elements | 133.8 | 84.3 | 1.59× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,186.1 | 745.0 | 1.59× faster |
| flip | 3 elements | 416.2 | 260.5 | 1.60× faster |
| isinf | 1,024 elements | 582.9 | 364.6 | 1.60× faster |
| flip | 1,024 elements | 416.5 | 260.4 | 1.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,646.5 | 2,904.5 | 1.60× faster |
| Array method: min | 1,024 elements | 710.5 | 443.6 | 1.60× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 852.7 | 529.6 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 389.1 | 241.5 | 1.61× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,065.0 | 660.8 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,735.0 | 2,934.5 | 1.61× faster |
| Output reuse: logical not | 8 × 3, float64 | 403.2 | 249.4 | 1.62× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,189.5 | 2,589.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,359.0 | 2,692.0 | 1.62× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,244.0 | 767.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,473.5 | 13,227.0 | 1.62× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,336.8 | 2,054.4 | 1.62× faster |
| Output reuse: log | 8 × 3, float64 | 521.6 | 320.7 | 1.63× faster |
| zeros | 3 elements | 169.7 | 104.0 | 1.63× faster |
| frombuffer | 1,024 elements | 267.6 | 163.8 | 1.63× faster |
| nvarray | 3 elements | 169.7 | 103.8 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,890.5 | 12,765.5 | 1.64× faster |
| in-place floor divide | 1,024 elements | 2,058.0 | 1,253.0 | 1.64× faster |
| integer subtract | 1,024 elements, int64 | 693.3 | 421.9 | 1.64× faster |
| indices | 32 × 32 | 3,127.2 | 1,897.0 | 1.65× faster |
| where(condition): 1d | 8 elements | 372.6 | 224.6 | 1.66× faster |
| log | 1,024 elements | 6,081.3 | 3,658.8 | 1.66× faster |
| empty | 3 elements | 167.9 | 100.7 | 1.67× faster |
| equal | 1,024 elements | 572.7 | 343.2 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,458.5 | 2,069.0 | 1.67× faster |
| Output reuse: exp | 8 × 3, float64 | 519.4 | 310.6 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,366.0 | 4,986.0 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,433.5 | 2,046.0 | 1.68× faster |
| logical or | 1,024 elements | 1,606.3 | 956.9 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,326.5 | 13,281.0 | 1.68× faster |
| Output reuse: log | 512 × 3, float64 | 8,835.5 | 5,250.0 | 1.68× faster |
| diagonal | 32 × 32 | 603.0 | 357.3 | 1.69× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 935.0 | 553.5 | 1.69× faster |
| var | 1,024 elements | 10,193.9 | 6,032.3 | 1.69× faster |
| ndim | 1,024 elements | 179.2 | 106.0 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,144.0 | 10,132.0 | 1.69× faster |
| diagonal | 1 × 3 | 605.6 | 357.6 | 1.69× faster |
| ndim | 3 elements | 180.3 | 106.2 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,891.5 | 12,871.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,653.0 | 2,146.5 | 1.70× faster |
| array | 3 elements | 320.0 | 188.0 | 1.70× faster |
| random.rand | 1,024 elements | 6,213.5 | 3,637.1 | 1.71× faster |
| copysign | 1,024 elements | 1,266.0 | 738.0 | 1.72× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,564.5 | 911.5 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,823.0 | 5,140.0 | 1.72× faster |
| copysign | 3 elements | 395.7 | 230.1 | 1.72× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,796.5 | 2,783.0 | 1.72× faster |
| Output reuse: add | 512 × 3, float64 | 1,026.0 | 595.2 | 1.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,117.0 | 2,386.5 | 1.73× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,198.0 | 693.5 | 1.73× faster |
| nvarray | 1,024 elements | 291.7 | 168.3 | 1.73× faster |
| Output reuse: negative | 512 × 3, float64 | 750.3 | 432.0 | 1.74× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,570.5 | 904.0 | 1.74× faster |
| not equal | 1,024 elements | 544.3 | 313.2 | 1.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,533.5 | 2,607.5 | 1.74× faster |
| greater equal | 1,024 elements | 548.3 | 315.3 | 1.74× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,787.5 | 2,753.0 | 1.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,057.0 | 1,755.0 | 1.74× faster |
| empty like | 3 elements | 281.1 | 161.2 | 1.74× faster |
| exp | 1,024 elements | 5,982.2 | 3,423.8 | 1.75× faster |
| less | 1,024 elements | 550.9 | 315.0 | 1.75× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,214.0 | 1,833.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,624.0 | 924.5 | 1.76× faster |
| Output reuse: exp | 512 × 3, float64 | 8,646.1 | 4,917.5 | 1.76× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,369.5 | 5,328.5 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,698.0 | 11,195.5 | 1.76× faster |
| Array protocol: unpickle | 3 int64 elements | 2,845.6 | 1,615.7 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 428.5 | 243.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,152.5 | 5,190.0 | 1.76× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,025.1 | 580.3 | 1.77× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,893.0 | 9,545.0 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,624.5 | 916.5 | 1.77× faster |
| Arguments: tobytes order | 512 × 3, float64 | 911.2 | 513.1 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,059.5 | 2,846.5 | 1.78× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,350.5 | 1,879.5 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,219.5 | 11,889.5 | 1.78× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 427.0 | 239.0 | 1.79× faster |
| Array method: max | 1,024 elements | 715.9 | 400.3 | 1.79× faster |
| Output reuse: clip | 512 × 3, float64 | 2,533.5 | 1,415.6 | 1.79× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 913.0 | 510.0 | 1.79× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,385.0 | 771.0 | 1.80× faster |
| bincount | 3 elements | 357.2 | 198.7 | 1.80× faster |
| fmax | 3 elements | 427.2 | 237.2 | 1.80× faster |
| add | 3 elements | 369.9 | 205.2 | 1.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,114.0 | 2,836.5 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,054.5 | 2,801.0 | 1.80× faster |
| size | 1,024 elements | 219.5 | 121.6 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,450.0 | 2,461.5 | 1.81× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 444.6 | 245.9 | 1.81× faster |
| fmin | 3 elements | 437.4 | 241.8 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,252.5 | 1,798.0 | 1.81× faster |
| fromiter | 3 elements | 533.0 | 294.6 | 1.81× faster |
| size | 3 elements | 220.0 | 121.3 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,751.0 | 10,866.5 | 1.82× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,283.1 | 1,254.2 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,406.5 | 772.0 | 1.82× faster |
| arcsinh | 3 elements | 403.8 | 221.6 | 1.82× faster |
| Output reuse: log1p | 8 × 3, float64 | 563.6 | 308.5 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,993.0 | 10,391.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,227.5 | 2,311.5 | 1.83× faster |
| bitwise not | 1,024 elements | 558.2 | 305.1 | 1.83× faster |
| bitwise invert | 1,024 elements | 557.2 | 304.4 | 1.83× faster |
| integer operator.subtract | 1,024 elements, int64 | 809.3 | 441.9 | 1.83× faster |
| greater | 1,024 elements | 580.0 | 316.5 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,751.0 | 2,045.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,488.0 | 809.0 | 1.84× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 377.3 | 205.1 | 1.84× faster |
| var | 3 elements | 8,657.4 | 4,705.3 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,485.5 | 806.0 | 1.84× faster |
| fabs | 3 elements | 368.7 | 200.0 | 1.84× faster |
| Output reuse: log2 | 8 × 3, float64 | 552.3 | 299.4 | 1.84× faster |
| in-place power | 1,024 elements | 864.0 | 467.0 | 1.85× faster |
| bitwise xor | 1,024 elements | 677.6 | 366.2 | 1.85× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,359.0 | 9,367.5 | 1.85× faster |
| empty | 1,024 elements | 218.1 | 117.6 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,070.5 | 2,734.0 | 1.85× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,182.0 | 1,176.5 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,327.5 | 10,413.0 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,855.5 | 11,770.5 | 1.86× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,303.0 | 701.5 | 1.86× faster |
| subtract | 3 elements | 368.6 | 198.4 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,259.5 | 1,751.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,586.5 | 4,610.0 | 1.86× faster |
| multiply | 3 elements | 373.0 | 200.2 | 1.86× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 975.0 | 523.2 | 1.86× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,593.6 | 14,791.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,348.5 | 2,330.5 | 1.87× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 438.5 | 235.0 | 1.87× faster |
| Array method: all | 1,024 elements | 1,285.9 | 688.0 | 1.87× faster |
| sinh | 3 elements | 398.3 | 213.1 | 1.87× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,405.0 | 751.5 | 1.87× faster |
| Output reuse: expm1 | 8 × 3, float64 | 547.9 | 292.9 | 1.87× faster |
| atleast 2d | 1,024 elements | 480.2 | 256.3 | 1.87× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 718.0 | 383.1 | 1.87× faster |
| invert | 1,024 elements | 571.8 | 305.0 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,224.0 | 11,837.0 | 1.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,419.0 | 2,885.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,544.0 | 822.0 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,957.5 | 2,106.0 | 1.88× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,269.5 | 675.5 | 1.88× faster |
| negative | 1,024 elements | 571.7 | 304.1 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,857.5 | 4,711.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,436.0 | 763.5 | 1.88× faster |
| column stack | 1,024 elements | 2,584.9 | 1,373.8 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,144.0 | 2,732.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,461.5 | 2,369.0 | 1.88× faster |
| integer operator.negative | 1,024 elements, int64 | 602.5 | 319.9 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,916.0 | 2,607.0 | 1.89× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 716.4 | 379.8 | 1.89× faster |
| Array method: flatten | 3 elements | 247.4 | 130.9 | 1.89× faster |
| Output reuse: radians | 8 × 3, float64 | 396.9 | 210.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,552.0 | 821.0 | 1.89× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,141.4 | 603.2 | 1.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,883.5 | 2,047.5 | 1.90× faster |
| bitwise or | 1,024 elements | 678.1 | 357.2 | 1.90× faster |
| atleast 2d | 3 elements | 486.0 | 255.8 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,405.5 | 11,792.0 | 1.90× faster |
| Arguments: empty like shape | 512 × 3, float64 | 462.1 | 243.2 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,497.5 | 2,892.0 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,651.0 | 11,384.0 | 1.90× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 683.5 | 1.90× faster |
| Array method: copy | 3 elements | 242.4 | 127.4 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,655.0 | 11,375.0 | 1.90× faster |
| Arguments: fromiter count | 8 Python integers | 685.2 | 359.5 | 1.91× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,004.5 | 527.0 | 1.91× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,013.0 | 530.0 | 1.91× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,212.0 | 1,157.0 | 1.91× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,115.0 | 582.5 | 1.91× faster |
| integer operator.invert | 1,024 elements, int64 | 564.9 | 294.8 | 1.92× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,479.5 | 771.5 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,089.5 | 2,651.5 | 1.92× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 460.3 | 239.7 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,248.5 | 4,813.5 | 1.92× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,468.0 | 764.0 | 1.92× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,980.5 | 1,030.5 | 1.92× faster |
| Arguments: bincount weights | 8 elements | 533.6 | 277.6 | 1.92× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,107.5 | 576.0 | 1.92× faster |
| interp.periodic | 1,024 elements | 38,150.4 | 19,829.4 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,113.5 | 2,136.5 | 1.93× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,044.5 | 2,620.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,855.5 | 1,999.5 | 1.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,562.0 | 810.0 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,290.5 | 2,222.5 | 1.93× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,381.5 | 2,786.5 | 1.93× faster |
| Output reuse: greater | 512 × 3, float64 | 820.9 | 424.7 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,842.0 | 1,985.5 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,005.5 | 2,583.0 | 1.94× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,852.5 | 1,986.0 | 1.94× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 719.3 | 370.7 | 1.94× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,096.0 | 564.0 | 1.94× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,591.5 | 817.0 | 1.95× faster |
| Output reuse: greater equal | 512 × 3, float64 | 813.2 | 417.1 | 1.95× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,847.4 | 2,481.2 | 1.95× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,327.0 | 679.0 | 1.95× faster |
| abs | 1,024 elements | 573.9 | 293.5 | 1.96× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,196.5 | 2,655.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,556.0 | 4,879.0 | 1.96× faster |
| squeeze | 1 × 16 × 64 | 288.8 | 147.4 | 1.96× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,134.5 | 2,616.5 | 1.96× faster |
| log10 | 3 elements | 383.6 | 195.4 | 1.96× faster |
| expm1 | 3 elements | 377.4 | 192.2 | 1.96× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 429.0 | 218.0 | 1.97× faster |
| arctan2 | 3 elements | 402.5 | 204.3 | 1.97× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,488.0 | 755.0 | 1.97× faster |
| log1p | 3 elements | 381.2 | 193.4 | 1.97× faster |
| Output reuse: divide | 8 × 3, float64 | 629.0 | 319.0 | 1.97× faster |
| sin out | 8 elements | 427.9 | 217.0 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,080.5 | 1,562.0 | 1.97× faster |
| logical xor | 3 elements | 370.8 | 188.0 | 1.97× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 432.0 | 219.0 | 1.97× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,504.0 | 762.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,774.0 | 3,426.0 | 1.98× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,069.5 | 2,058.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,762.0 | 3,418.0 | 1.98× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,639.0 | 2,850.0 | 1.98× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,498.0 | 757.0 | 1.98× faster |
| empty like | 1,024 elements | 314.4 | 158.7 | 1.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,183.5 | 1,606.5 | 1.98× faster |
| integer less | 1,024 elements, int64 | 646.3 | 326.1 | 1.98× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,595.5 | 2,821.0 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,887.0 | 8,510.5 | 1.98× faster |
| arange | 1,024 elements | 668.4 | 336.7 | 1.99× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,314.5 | 2,672.5 | 1.99× faster |
| rint | 3 elements | 365.8 | 183.5 | 1.99× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,233.5 | 9,141.5 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,164.5 | 1,586.5 | 1.99× faster |
| rad2deg | 3 elements | 329.1 | 164.9 | 2.00× faster |
| logical or | 3 elements | 374.1 | 187.4 | 2.00× faster |
| integer greater | 1,024 elements, int64 | 652.1 | 326.1 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,072.5 | 2,035.0 | 2.00× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 699.8 | 349.4 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,441.0 | 1,718.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,226.5 | 2,601.5 | 2.01× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,999.5 | 2,486.0 | 2.01× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 711.0 | 353.5 | 2.01× faster |
| log | 3 elements | 373.6 | 185.5 | 2.01× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,884.0 | 3,415.5 | 2.02× faster |
| Output reuse: add | 8 × 3, float64 | 635.9 | 315.4 | 2.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,676.0 | 2,318.5 | 2.02× faster |
| integer less equal | 1,024 elements, int64 | 655.2 | 324.8 | 2.02× faster |
| arcsin | 3 elements | 374.2 | 185.4 | 2.02× faster |
| radians | 3 elements | 328.4 | 162.6 | 2.02× faster |
| integer greater equal | 1,024 elements, int64 | 656.8 | 325.2 | 2.02× faster |
| degrees | 3 elements | 329.8 | 163.0 | 2.02× faster |
| absolute | 1,024 elements | 594.7 | 293.9 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,659.5 | 2,302.5 | 2.02× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,727.1 | 5,793.1 | 2.02× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,394.9 | 688.9 | 2.02× faster |
| where(condition): 1d | 512 elements | 1,475.9 | 728.6 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,505.5 | 2,717.5 | 2.03× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,433.0 | 3,659.0 | 2.03× faster |
| where(condition): 2d | 8 × 2 | 664.4 | 327.0 | 2.03× faster |
| 2D vector addition | pre-existing rows | 398.5 | 195.9 | 2.03× faster |
| Output reuse: log10 | 8 × 3, float64 | 610.7 | 300.1 | 2.03× faster |
| log2 | 3 elements | 377.7 | 185.2 | 2.04× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,184.0 | 580.5 | 2.04× faster |
| arctan | 3 elements | 376.0 | 184.3 | 2.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,905.5 | 933.5 | 2.04× faster |
| 3D vector addition | pre-existing rows | 399.1 | 195.4 | 2.04× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,189.5 | 582.0 | 2.04× faster |
| deg2rad | 3 elements | 330.2 | 161.5 | 2.04× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,035.0 | 1,971.1 | 2.05× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 726.0 | 354.5 | 2.05× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,058.0 | 1,492.0 | 2.05× faster |
| prod | 1,024 elements | 2,428.5 | 1,184.5 | 2.05× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,946.5 | 1,436.5 | 2.05× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,460.5 | 8,997.5 | 2.05× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,027.5 | 1,475.5 | 2.05× faster |
| Output reuse: less | 512 × 3, float64 | 802.3 | 390.7 | 2.05× faster |
| fmin.different | 3 elements | 406.3 | 197.7 | 2.06× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 445.0 | 216.5 | 2.06× faster |
| Output reuse: multiply | 8 × 3, float64 | 636.4 | 309.5 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,851.5 | 2,843.5 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,987.5 | 2,909.0 | 2.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,817.5 | 3,791.5 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,910.5 | 926.5 | 2.06× faster |
| 2D vector subtraction | pre-existing rows | 395.7 | 191.8 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,924.0 | 1,416.5 | 2.06× faster |
| random.uniform | 1,024 elements | 7,795.3 | 3,772.2 | 2.07× faster |
| exp | 3 elements | 374.5 | 181.1 | 2.07× faster |
| Output reuse: subtract | 8 × 3, float64 | 639.1 | 309.0 | 2.07× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 712.0 | 344.0 | 2.07× faster |
| Arguments: interp period | 512 elements | 16,600.2 | 8,008.5 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,485.0 | 10,846.5 | 2.07× faster |
| cumprod | 1,024 elements | 5,269.8 | 2,537.5 | 2.08× faster |
| 3D vector subtraction | pre-existing rows | 396.3 | 190.8 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,289.0 | 2,544.0 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,744.5 | 10,932.0 | 2.08× faster |
| integer divmod | 3 elements, int64 | 932.0 | 447.7 | 2.08× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.8 | 192.0 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,083.5 | 1,480.5 | 2.08× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.0 | 191.3 | 2.09× faster |
| integer operator.less equal | 1,024 elements, int64 | 678.9 | 325.4 | 2.09× faster |
| arange | 3 elements | 355.1 | 170.2 | 2.09× faster |
| Output reuse: equal | 512 × 3, float64 | 795.0 | 381.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,540.0 | 2,175.5 | 2.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,399.5 | 670.5 | 2.09× faster |
| divide | 3 elements | 360.7 | 172.8 | 2.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,914.5 | 11,920.5 | 2.09× faster |
| true divide | 3 elements | 360.6 | 172.4 | 2.09× faster |
| integer operator.less | 1,024 elements, int64 | 676.9 | 323.6 | 2.09× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,570.4 | 5,998.7 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,054.5 | 8,599.0 | 2.10× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,055.0 | 10,489.5 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,382.0 | 1,607.5 | 2.10× faster |
| Output reuse: less equal | 512 × 3, float64 | 800.7 | 380.4 | 2.10× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,060.9 | 504.0 | 2.10× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,217.0 | 1,528.0 | 2.11× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,097.0 | 520.0 | 2.11× faster |
| Output reuse: not equal | 512 × 3, float64 | 805.3 | 380.9 | 2.11× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,209.5 | 1,517.5 | 2.11× faster |
| argmax | 1,024 elements | 1,098.5 | 518.8 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,483.5 | 2,585.5 | 2.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,224.0 | 1,520.0 | 2.12× faster |
| integer operator.greater | 1,024 elements, int64 | 680.7 | 320.8 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,297.5 | 1,554.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,375.5 | 647.5 | 2.12× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,389.4 | 653.5 | 2.13× faster |
| operator.divmod | 3 elements | 993.7 | 467.2 | 2.13× faster |
| take | 1,024 elements | 2,243.2 | 1,054.2 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,675.0 | 1,724.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,910.5 | 1,364.5 | 2.13× faster |
| Output reuse: concatenate | 8 × 3, float64 | 817.0 | 382.4 | 2.14× faster |
| integer equal | 1,024 elements, int64 | 578.9 | 270.3 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,189.0 | 554.0 | 2.15× faster |
| signbit | 3 elements | 369.6 | 172.1 | 2.15× faster |
| Array method: astype | 3 elements | 308.9 | 143.6 | 2.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,152.5 | 1,465.0 | 2.15× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,354.0 | 629.0 | 2.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,691.5 | 11,932.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,277.0 | 1,520.0 | 2.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,736.0 | 805.0 | 2.16× faster |
| isfinite | 3 elements | 379.7 | 176.0 | 2.16× faster |
| integer add | 3 elements, int64 | 363.8 | 168.6 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,185.0 | 549.0 | 2.16× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,229.5 | 569.5 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,626.5 | 10,464.0 | 2.16× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,218.5 | 563.0 | 2.16× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,144.0 | 528.5 | 2.16× faster |
| copy | 3 elements | 432.3 | 199.7 | 2.16× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,106.0 | 1,434.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,193.5 | 551.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,185.5 | 547.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,721.0 | 2,175.5 | 2.17× faster |
| integer floor divide | 3 elements, int64 | 384.6 | 176.9 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,482.0 | 2,061.0 | 2.17× faster |
| isnan | 3 elements | 378.9 | 174.1 | 2.18× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,231.0 | 565.5 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,325.0 | 1,526.5 | 2.18× faster |
| hypot | 3 elements | 376.0 | 172.2 | 2.18× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,309.5 | 1,513.0 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,608.0 | 1,648.0 | 2.19× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,709.0 | 2,605.5 | 2.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,158.0 | 11,472.0 | 2.19× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 667.0 | 303.5 | 2.20× faster |
| Output reuse: sign | 8 × 3, float64 | 403.5 | 183.5 | 2.20× faster |
| arcsinh | 1,024 elements | 16,990.0 | 7,725.2 | 2.20× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,325.0 | 1,510.5 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,990.0 | 1,358.0 | 2.20× faster |
| isinf | 3 elements | 378.5 | 171.9 | 2.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,484.5 | 11,559.0 | 2.20× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,452.5 | 3,830.0 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,846.5 | 1,741.0 | 2.21× faster |
| squared distance | 1,024 elements | 1,574.3 | 712.4 | 2.21× faster |
| integer operator.greater equal | 1,024 elements, int64 | 713.8 | 323.0 | 2.21× faster |
| Array method: copy | 1,024 elements | 429.9 | 194.5 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,124.5 | 2,316.5 | 2.21× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,208.5 | 546.0 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,158.0 | 1,878.5 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,108.5 | 3,663.0 | 2.21× faster |
| searchsorted | 1,024 elements | 13,606.7 | 6,143.3 | 2.21× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,436.1 | 2,449.3 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,008.5 | 22,525.5 | 2.22× faster |
| repeat | 1,024 elements | 2,801.6 | 1,261.4 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 808.5 | 364.0 | 2.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,767.0 | 2,146.0 | 2.22× faster |
| integer multiply | 3 elements, int64 | 372.5 | 167.4 | 2.23× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,233.5 | 554.0 | 2.23× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.5 | 538.5 | 2.23× faster |
| right shift | 1,024 elements | 788.6 | 353.3 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,385.0 | 22,552.5 | 2.23× faster |
| vstack | 1,024 elements | 2,235.3 | 1,000.3 | 2.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,759.5 | 5,707.0 | 2.24× faster |
| floor | 3 elements | 338.2 | 151.2 | 2.24× faster |
| ceil | 3 elements | 338.1 | 151.1 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,865.5 | 8,421.5 | 2.24× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,287.5 | 574.0 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 653.5 | 291.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,959.0 | 2,206.5 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,232.0 | 547.5 | 2.25× faster |
| right shift | 3 elements | 362.7 | 161.1 | 2.25× faster |
| integer not equal | 1,024 elements, int64 | 603.4 | 267.8 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,238.0 | 549.0 | 2.26× faster |
| Output reuse: ceil | 8 × 3, float64 | 387.8 | 171.9 | 2.26× faster |
| integer remainder | 3 elements, int64 | 396.3 | 175.6 | 2.26× faster |
| integer mod | 3 elements, int64 | 396.1 | 175.5 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,446.0 | 7,723.0 | 2.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,236.5 | 1,431.5 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,797.0 | 8,310.0 | 2.26× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,754.5 | 1,659.0 | 2.26× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,264.0 | 558.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,963.5 | 10,566.0 | 2.27× faster |
| operator.right shift | 1,024 elements | 786.8 | 346.7 | 2.27× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.5 | 488.0 | 2.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,857.5 | 1,698.0 | 2.27× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 649.0 | 285.5 | 2.27× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 654.0 | 287.5 | 2.27× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 829.0 | 364.3 | 2.28× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,226.5 | 1,856.5 | 2.28× faster |
| Array method: flatten | 1,024 elements | 439.6 | 193.0 | 2.28× faster |
| Output reuse: sqrt | 8 × 3, float64 | 377.5 | 165.7 | 2.28× faster |
| copy | 1,024 elements | 632.0 | 277.4 | 2.28× faster |
| left shift | 1,024 elements | 681.6 | 299.1 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,734.0 | 1,638.0 | 2.28× faster |
| bitwise xor | 3 elements | 363.9 | 159.6 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,802.0 | 10,439.0 | 2.28× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 691.0 | 303.0 | 2.28× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,783.5 | 2,097.0 | 2.28× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,754.0 | 7,782.5 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,830.0 | 8,253.0 | 2.28× faster |
| Output reuse: floor | 8 × 3, float64 | 387.3 | 169.7 | 2.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,759.5 | 770.5 | 2.28× faster |
| tan | 3 elements | 341.1 | 149.3 | 2.28× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,615.5 | 2,015.5 | 2.29× faster |
| bitwise and | 3 elements | 364.2 | 158.9 | 2.29× faster |
| integer subtract | 3 elements, int64 | 382.2 | 166.7 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 816.5 | 356.0 | 2.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,584.0 | 690.5 | 2.29× faster |
| Arguments: take clip | 512 × 3, float64 | 2,531.8 | 1,103.4 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,164.5 | 507.5 | 2.29× faster |
| bitwise or | 3 elements | 364.1 | 158.6 | 2.30× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,592.2 | 2,432.5 | 2.30× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,251.5 | 544.0 | 2.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,272.0 | 552.5 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,505.0 | 8,032.5 | 2.30× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,268.5 | 550.0 | 2.31× faster |
| integer power | 3 elements, int64 | 363.8 | 157.6 | 2.31× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,295.0 | 561.0 | 2.31× faster |
| Output reuse: rint | 8 × 3, float64 | 388.6 | 168.2 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,211.0 | 524.0 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,123.5 | 486.0 | 2.31× faster |
| integer pow | 3 elements, int64 | 364.1 | 157.5 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,573.5 | 1,977.5 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,380.5 | 1,893.5 | 2.31× faster |
| sin | 3 elements | 341.7 | 147.7 | 2.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,866.5 | 1,238.5 | 2.31× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,278.5 | 551.5 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,395.5 | 1,462.5 | 2.32× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,924.0 | 2,120.5 | 2.32× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,018.5 | 1,730.5 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,397.0 | 10,075.0 | 2.32× faster |
| cos | 3 elements | 342.0 | 147.2 | 2.32× faster |
| left shift | 3 elements | 368.6 | 158.5 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,269.0 | 545.5 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,577.5 | 1,967.5 | 2.33× faster |
| minimum | 3 elements | 381.1 | 163.8 | 2.33× faster |
| logical and | 3 elements | 373.4 | 160.3 | 2.33× faster |
| Output reuse: invert | 8 × 3, int64 | 380.9 | 163.5 | 2.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,404.5 | 601.0 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,486.0 | 11,330.5 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,275.5 | 8,240.5 | 2.34× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,961.5 | 2,120.0 | 2.34× faster |
| Output reuse: signbit | 8 × 3, float64 | 379.9 | 162.3 | 2.34× faster |
| sqrt out | 8 elements | 370.4 | 158.1 | 2.34× faster |
| unravel index | 3 elements | 742.9 | 317.0 | 2.34× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,267.5 | 540.5 | 2.35× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,093.1 | 465.7 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,011.5 | 1,708.0 | 2.35× faster |
| maximum | 3 elements | 380.9 | 162.1 | 2.35× faster |
| arccos | 3 elements | 337.0 | 143.4 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 868.5 | 369.5 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,315.0 | 1,410.0 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,395.5 | 7,819.0 | 2.35× faster |
| divmod | 3 elements | 914.6 | 388.5 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,143.0 | 11,097.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,391.0 | 7,806.0 | 2.36× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,328.5 | 563.5 | 2.36× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,380.0 | 585.0 | 2.36× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,029.0 | 3,399.5 | 2.36× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,296.1 | 1,394.1 | 2.36× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,207.5 | 510.5 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,162.5 | 11,057.5 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 812.0 | 343.0 | 2.37× faster |
| Output reuse: abs | 8 × 3, float64 | 389.5 | 164.5 | 2.37× faster |
| Array protocol: pickle | 3 int64 elements | 4,296.1 | 1,813.2 | 2.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,128.0 | 2,161.0 | 2.37× faster |
| Output reuse: positive | 8 × 3, float64 | 386.6 | 162.9 | 2.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,118.0 | 471.0 | 2.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,767.5 | 744.5 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,131.0 | 10,585.5 | 2.37× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,129.5 | 2,159.5 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 827.0 | 348.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,566.5 | 1,920.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,596.5 | 9,919.5 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,308.5 | 550.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,766.5 | 1,998.5 | 2.39× faster |
| nonzero | 3 elements | 506.8 | 212.4 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 880.5 | 369.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 848.0 | 355.0 | 2.39× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,798.5 | 1,169.0 | 2.39× faster |
| Output reuse: isnan | 8 × 3, float64 | 393.7 | 164.4 | 2.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,961.0 | 1,654.0 | 2.39× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,332.0 | 556.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,818.0 | 2,010.0 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,040.5 | 1,684.0 | 2.40× faster |
| integer operator.not equal | 1,024 elements, int64 | 633.5 | 263.9 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 851.0 | 354.5 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 741.0 | 308.5 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,469.5 | 10,596.0 | 2.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,864.0 | 1,191.0 | 2.40× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,277.5 | 530.5 | 2.41× faster |
| 3D vector component-wise division | pre-existing rows | 385.6 | 160.1 | 2.41× faster |
| 2D vector component-wise division | pre-existing rows | 385.7 | 160.0 | 2.41× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,417.5 | 587.0 | 2.41× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 680.0 | 281.5 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,928.0 | 1,211.0 | 2.42× faster |
| integer operator.equal | 1,024 elements, int64 | 642.0 | 265.3 | 2.42× faster |
| random.randint | 1,024 elements | 11,492.9 | 4,747.3 | 2.42× faster |
| transpose | 16 × 64 | 362.0 | 149.5 | 2.42× faster |
| operator.floordiv | 3 elements | 414.3 | 170.5 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,348.0 | 554.5 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,981.0 | 1,226.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,387.0 | 570.0 | 2.43× faster |
| integer power | 1,024 elements, int64 | 2,355.0 | 967.7 | 2.43× faster |
| integer pow | 1,024 elements, int64 | 2,355.3 | 967.8 | 2.43× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,274.1 | 523.4 | 2.43× faster |
| transpose | 1 × 3 | 363.2 | 149.2 | 2.43× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,107.8 | 865.0 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,173.0 | 481.0 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.5 | 369.0 | 2.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,271.5 | 521.0 | 2.44× faster |
| arctan | 1,024 elements | 6,200.3 | 2,537.3 | 2.44× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,330.5 | 1,771.5 | 2.44× faster |
| Output reuse: isfinite | 8 × 3, float64 | 397.0 | 162.4 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 854.5 | 349.5 | 2.44× faster |
| shape | 1,024 elements | 203.7 | 83.2 | 2.45× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,883.5 | 1,177.5 | 2.45× faster |
| Output reuse: negative | 8 × 3, float64 | 407.5 | 166.3 | 2.45× faster |
| Output reuse: isinf | 8 × 3, float64 | 394.1 | 160.8 | 2.45× faster |
| shape | 3 elements | 203.2 | 82.9 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,381.5 | 1,377.0 | 2.46× faster |
| bitwise invert | 3 elements | 334.0 | 136.0 | 2.46× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,283.5 | 522.0 | 2.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,863.0 | 1,164.0 | 2.46× faster |
| Arguments: tobytes order | 8 × 3, float64 | 373.5 | 151.8 | 2.46× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,808.5 | 734.5 | 2.46× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,296.5 | 526.5 | 2.46× faster |
| invert | 3 elements | 333.2 | 135.2 | 2.46× faster |
| Output reuse: fabs | 8 × 3, float64 | 398.4 | 161.6 | 2.47× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,133.0 | 459.5 | 2.47× faster |
| Output reuse: hypot | 8 × 3, float64 | 806.8 | 327.0 | 2.47× faster |
| integer operator.add | 3 elements, int64 | 394.1 | 159.7 | 2.47× faster |
| bitwise not | 3 elements | 333.3 | 134.9 | 2.47× faster |
| integer less equal | 3 elements, int64 | 364.7 | 147.6 | 2.47× faster |
| Output reuse: vecdot | 8 × 3, float64 | 913.5 | 369.7 | 2.47× faster |
| not equal | 3 elements | 377.1 | 152.6 | 2.47× faster |
| integer not equal | 3 elements, int64 | 365.4 | 147.8 | 2.47× faster |
| integer less | 3 elements, int64 | 365.4 | 147.7 | 2.47× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,315.5 | 531.5 | 2.48× faster |
| integer equal | 3 elements, int64 | 366.6 | 148.0 | 2.48× faster |
| integer operator.power | 1,024 elements, int64 | 2,387.1 | 962.4 | 2.48× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 918.2 | 369.7 | 2.48× faster |
| integer greater | 3 elements, int64 | 366.3 | 147.4 | 2.49× faster |
| integer greater equal | 3 elements, int64 | 366.6 | 147.4 | 2.49× faster |
| isscalar | 1,024 elements | 676.8 | 271.8 | 2.49× faster |
| equal | 3 elements | 380.2 | 152.6 | 2.49× faster |
| less equal | 3 elements | 377.4 | 151.4 | 2.49× faster |
| logical not | 3 elements | 339.3 | 136.0 | 2.49× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,959.0 | 1,987.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 928.5 | 372.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,038.0 | 1,216.5 | 2.50× faster |
| positive | 3 elements | 334.7 | 134.0 | 2.50× faster |
| isscalar | 3 elements | 678.0 | 271.4 | 2.50× faster |
| where | 1,024 elements | 1,689.3 | 676.2 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,765.5 | 2,707.0 | 2.50× faster |
| logical and | 1,024 elements | 1,606.0 | 641.8 | 2.50× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,909.4 | 3,559.0 | 2.50× faster |
| integer operator.remainder | 3 elements, int64 | 418.9 | 167.3 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,079.5 | 431.0 | 2.50× faster |
| greater equal | 3 elements | 378.1 | 150.9 | 2.51× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,065.0 | 1,222.0 | 2.51× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,398.5 | 557.0 | 2.51× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,274.5 | 507.0 | 2.51× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,463.0 | 979.5 | 2.51× faster |
| less | 3 elements | 379.1 | 150.6 | 2.52× faster |
| arcsin | 1,024 elements | 6,189.7 | 2,455.9 | 2.52× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,202.0 | 3,253.0 | 2.52× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,405.5 | 2,540.0 | 2.52× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,968.5 | 1,177.0 | 2.52× faster |
| result type | 3 elements | 183.6 | 72.6 | 2.53× faster |
| integer negative | 3 elements, int64 | 338.4 | 133.8 | 2.53× faster |
| sign | 3 elements | 341.5 | 135.0 | 2.53× faster |
| result type | 1,024 elements | 183.6 | 72.5 | 2.53× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 748.5 | 295.5 | 2.53× faster |
| integer positive | 3 elements, int64 | 332.4 | 131.2 | 2.53× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,996.0 | 1,970.5 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 889.5 | 350.5 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,112.0 | 9,106.5 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,949.0 | 1,553.5 | 2.54× faster |
| greater | 3 elements | 385.9 | 151.8 | 2.54× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,396.0 | 549.0 | 2.54× faster |
| log1p | 1,024 elements | 8,335.5 | 3,273.7 | 2.55× faster |
| integer operator.multiply | 3 elements, int64 | 402.6 | 158.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,113.0 | 1,613.0 | 2.55× faster |
| operator.right shift | 3 elements | 394.0 | 154.4 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,396.5 | 9,556.5 | 2.55× faster |
| reshape | 1,024 elements | 635.6 | 248.4 | 2.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,132.0 | 833.0 | 2.56× faster |
| operator.left shift | 1,024 elements | 696.8 | 272.1 | 2.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 758.5 | 296.0 | 2.56× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,071.0 | 417.5 | 2.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,860.5 | 725.0 | 2.57× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,135.5 | 8,229.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,332.0 | 518.0 | 2.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,167.0 | 453.5 | 2.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,384.5 | 538.0 | 2.57× faster |
| integer minimum | 3 elements, int64 | 372.7 | 144.8 | 2.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,374.0 | 1,696.0 | 2.58× faster |
| integer operator.subtract | 3 elements, int64 | 410.2 | 159.0 | 2.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,363.5 | 1,689.0 | 2.58× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 604.6 | 233.9 | 2.58× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,922.8 | 743.8 | 2.59× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,471.5 | 956.0 | 2.59× faster |
| interp | 3 elements | 783.4 | 303.0 | 2.59× faster |
| interp.unordered | 3 elements | 804.9 | 311.3 | 2.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,016.0 | 1,551.0 | 2.59× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,341.5 | 1,290.5 | 2.59× faster |
| in-place right shift | 1,024 elements | 1,385.5 | 535.0 | 2.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,422.0 | 549.0 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,596.5 | 2,160.5 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,588.5 | 2,156.0 | 2.59× faster |
| dot | 1,024 elements | 609.7 | 235.2 | 2.59× faster |
| matmul | 1,024 elements | 844.0 | 325.1 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,246.5 | 1,250.0 | 2.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,320.5 | 508.0 | 2.60× faster |
| integer operator.power | 3 elements, int64 | 388.2 | 149.2 | 2.60× faster |
| operator.xor | 3 elements | 396.7 | 152.4 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,553.5 | 3,284.5 | 2.60× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,020.5 | 6,918.0 | 2.60× faster |
| integer operator.bitwise or | 3 elements, int64 | 394.4 | 151.4 | 2.61× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,038.0 | 1,550.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,251.0 | 1,247.5 | 2.61× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,645.0 | 2,166.0 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,697.0 | 2,183.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,373.0 | 2,058.5 | 2.61× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 404.2 | 154.8 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,669.0 | 9,059.0 | 2.61× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,326.0 | 507.5 | 2.61× faster |
| integer operator.bitwise and | 3 elements, int64 | 397.4 | 151.9 | 2.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,903.5 | 6,448.0 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,680.0 | 2,165.5 | 2.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,930.0 | 6,452.5 | 2.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,429.0 | 544.5 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,368.0 | 2,045.0 | 2.62× faster |
| integer abs | 3 elements, int64 | 331.1 | 126.1 | 2.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,304.0 | 9,636.0 | 2.63× faster |
| integer absolute | 3 elements, int64 | 331.2 | 126.1 | 2.63× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,319.0 | 502.0 | 2.63× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,434.0 | 545.5 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,900.5 | 9,471.5 | 2.63× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,926.0 | 1,493.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,359.5 | 2,037.5 | 2.63× faster |
| argmin | 1,024 elements | 1,093.0 | 415.5 | 2.63× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,352.5 | 1,654.5 | 2.63× faster |
| operator.left shift | 3 elements | 399.1 | 151.6 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,134.5 | 1,570.5 | 2.63× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,963.5 | 1,504.5 | 2.63× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,623.5 | 2,133.5 | 2.64× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,369.5 | 519.5 | 2.64× faster |
| log2 | 1,024 elements | 7,439.0 | 2,819.0 | 2.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,646.0 | 2,138.5 | 2.64× faster |
| diff | 1,024 elements | 2,273.2 | 860.7 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,353.0 | 2,026.5 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,153.0 | 436.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,593.0 | 2,113.0 | 2.65× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,102.5 | 416.0 | 2.65× faster |
| unique: return counts | 512 elements | 12,804.3 | 4,831.3 | 2.65× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,725.0 | 1,405.5 | 2.65× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 576.5 | 217.5 | 2.65× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,332.5 | 501.5 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,083.5 | 407.5 | 2.66× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,439.0 | 541.0 | 2.66× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,696.0 | 7,028.5 | 2.66× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,316.5 | 494.0 | 2.66× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,481.5 | 1,675.0 | 2.68× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,889.5 | 9,294.0 | 2.68× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,214.0 | 2,692.5 | 2.68× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,433.0 | 1,281.0 | 2.68× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,272.0 | 474.5 | 2.68× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,163.0 | 2,672.0 | 2.68× faster |
| sqrt | 3 elements | 327.2 | 122.0 | 2.68× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,823.5 | 4,034.4 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,455.5 | 542.5 | 2.68× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,235.6 | 3,433.5 | 2.69× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,105.0 | 410.5 | 2.69× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,516.5 | 6,878.0 | 2.69× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,010.0 | 6,312.5 | 2.69× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,082.5 | 401.5 | 2.70× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,090.0 | 404.0 | 2.70× faster |
| array equiv | 1,024 elements | 1,823.6 | 675.7 | 2.70× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.5 | 406.0 | 2.71× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,036.0 | 6,288.5 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,361.0 | 502.0 | 2.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,417.5 | 521.0 | 2.72× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,018.0 | 6,984.5 | 2.72× faster |
| frombuffer.offset | 3 elements | 482.6 | 177.2 | 2.72× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 711.0 | 261.0 | 2.72× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,060.5 | 389.0 | 2.73× faster |
| count nonzero | 3 elements | 269.5 | 98.8 | 2.73× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,351.5 | 495.0 | 2.73× faster |
| array equal | 1,024 elements | 1,587.1 | 580.9 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,207.0 | 1,538.5 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,413.0 | 516.5 | 2.74× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,317.0 | 481.0 | 2.74× faster |
| frombuffer.offset | 1,024 elements | 482.8 | 176.1 | 2.74× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,831.4 | 4,671.7 | 2.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,088.5 | 395.5 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,406.0 | 510.0 | 2.76× faster |
| vstack | 3 elements | 1,752.6 | 635.6 | 2.76× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 701.0 | 254.0 | 2.76× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,426.5 | 1,239.5 | 2.76× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,451.5 | 525.0 | 2.76× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,195.0 | 431.5 | 2.77× faster |
| fliplr | 3 elements | 345.4 | 124.7 | 2.77× faster |
| arccos | 1,024 elements | 6,318.2 | 2,280.2 | 2.77× faster |
| Output reuse: sign | 512 × 3, float64 | 1,710.7 | 617.3 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,417.5 | 1,233.0 | 2.77× faster |
| round.decimals | 3 elements | 2,292.2 | 827.0 | 2.77× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,116.5 | 763.2 | 2.77× faster |
| around.decimals | 3 elements | 2,274.2 | 819.2 | 2.78× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,249.5 | 1,528.0 | 2.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,119.5 | 401.0 | 2.79× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,388.0 | 497.0 | 2.79× faster |
| integer operator.less | 3 elements, int64 | 393.5 | 140.8 | 2.79× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,233.0 | 441.0 | 2.80× faster |
| argwhere | 1,024 elements | 5,247.4 | 1,873.4 | 2.80× faster |
| negative | 3 elements | 344.0 | 122.7 | 2.80× faster |
| nonzero | 1,024 elements | 2,901.0 | 1,034.7 | 2.80× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,637.0 | 2,367.0 | 2.80× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 732.0 | 261.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,140.5 | 406.5 | 2.81× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.5 | 381.5 | 2.81× faster |
| integer operator.greater equal | 3 elements, int64 | 394.8 | 140.6 | 2.81× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,448.5 | 515.5 | 2.81× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,311.0 | 466.5 | 2.81× faster |
| Output reuse: round | 8 × 3, float64 | 1,019.8 | 362.8 | 2.81× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,036.5 | 6,768.0 | 2.81× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,596.0 | 1,277.0 | 2.82× faster |
| integer operator.not equal | 3 elements, int64 | 394.4 | 140.0 | 2.82× faster |
| 2D vector unary plus | pre-existing rows | 353.6 | 125.4 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,578.5 | 1,268.0 | 2.82× faster |
| column stack | 3 elements | 1,609.3 | 570.2 | 2.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,395.0 | 2,265.0 | 2.82× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,120.5 | 396.5 | 2.83× faster |
| Arguments: index range | 512 × 3, float64 | 26,841.6 | 9,495.0 | 2.83× faster |
| 2D vector absolute value | pre-existing rows | 342.1 | 121.0 | 2.83× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,121.8 | 3,226.1 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,511.5 | 534.5 | 2.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,383.0 | 489.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,325.5 | 468.5 | 2.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,969.5 | 696.0 | 2.83× faster |
| integer operator.negative | 3 elements, int64 | 357.2 | 126.2 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,354.0 | 478.0 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,557.0 | 549.5 | 2.83× faster |
| integer operator.equal | 3 elements, int64 | 399.6 | 141.0 | 2.83× faster |
| integer operator.greater | 3 elements, int64 | 394.7 | 139.2 | 2.84× faster |
| sort | 3 elements, non-monotonic | 799.0 | 281.1 | 2.84× faster |
| integer divide | 3 elements, int64 | 827.6 | 291.1 | 2.84× faster |
| integer operator.invert | 3 elements, int64 | 353.4 | 124.3 | 2.84× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,326.5 | 1,521.5 | 2.84× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,201.5 | 5,344.0 | 2.84× faster |
| fliplr | 1,024 elements | 346.1 | 121.6 | 2.85× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,403.5 | 493.0 | 2.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,575.5 | 1,607.0 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,376.5 | 1,537.0 | 2.85× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,547.5 | 3,349.7 | 2.85× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,290.8 | 1,154.4 | 2.85× faster |
| integer operator.positive | 3 elements, int64 | 351.8 | 123.4 | 2.85× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,828.5 | 5,549.0 | 2.85× faster |
| in-place mod | 3 elements | 941.5 | 330.0 | 2.85× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,218.0 | 426.5 | 2.86× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,477.0 | 2,267.5 | 2.86× faster |
| abs | 3 elements | 343.6 | 120.2 | 2.86× faster |
| absolute | 3 elements | 343.0 | 119.9 | 2.86× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,331.0 | 1,513.5 | 2.86× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,218.5 | 425.5 | 2.86× faster |
| 3D vector absolute value | pre-existing rows | 342.8 | 119.6 | 2.87× faster |
| reshape | 3 elements | 664.6 | 231.7 | 2.87× faster |
| 3D vector unary plus | pre-existing rows | 354.1 | 123.3 | 2.87× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,307.5 | 455.0 | 2.87× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.0 | 384.0 | 2.88× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,859.5 | 4,466.0 | 2.88× faster |
| ptp | 1,024 elements | 2,373.6 | 824.3 | 2.88× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,986.9 | 689.9 | 2.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,660.0 | 2,310.5 | 2.88× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,590.5 | 1,592.0 | 2.88× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,221.5 | 423.5 | 2.88× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,384.5 | 1,519.0 | 2.89× faster |
| integer true divide | 3 elements, int64 | 841.9 | 291.3 | 2.89× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,198.5 | 1,103.6 | 2.90× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,133.3 | 1,770.9 | 2.90× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.0 | 380.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,646.5 | 1,253.0 | 2.91× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,209.6 | 415.6 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,392.5 | 478.0 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,508.0 | 1,887.5 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,076.0 | 1,051.0 | 2.93× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,019.1 | 348.1 | 2.93× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,210.6 | 754.9 | 2.93× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,240.5 | 423.5 | 2.93× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,142.7 | 730.8 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,517.5 | 1,538.0 | 2.94× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,854.5 | 6,077.5 | 2.94× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.5 | 374.0 | 2.94× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,205.5 | 410.0 | 2.94× faster |
| broadcast arrays | 1,024 elements | 1,094.6 | 372.1 | 2.94× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,405.5 | 477.5 | 2.94× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,319.5 | 447.5 | 2.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,545.5 | 1,540.0 | 2.95× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,258.0 | 426.0 | 2.95× faster |
| diag | 32 elements | 1,319.8 | 446.9 | 2.95× faster |
| integer operator.absolute | 3 elements, int64 | 351.2 | 118.8 | 2.96× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,301.0 | 440.0 | 2.96× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,603.0 | 1,556.5 | 2.96× faster |
| diag | 3 elements | 1,045.1 | 353.3 | 2.96× faster |
| around | 1,024 elements | 1,320.2 | 446.0 | 2.96× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,179.1 | 735.0 | 2.96× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,216.5 | 410.0 | 2.97× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,203.0 | 1,416.0 | 2.97× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,877.0 | 6,016.5 | 2.97× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,644.0 | 1,225.0 | 2.97× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,136.5 | 382.0 | 2.98× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,464.9 | 492.0 | 2.98× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,366.0 | 2,133.5 | 2.98× faster |
| random.rand | 3 elements | 523.9 | 175.1 | 2.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,449.0 | 484.0 | 2.99× faster |
| isneginf | 1,024 elements | 1,701.6 | 567.6 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,729.0 | 2,578.0 | 3.00× faster |
| Arguments: unique equal nan | 512 elements | 10,981.2 | 3,661.2 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.5 | 1,233.5 | 3.00× faster |
| flatnonzero | 3 elements | 886.5 | 294.8 | 3.01× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,235.0 | 5,065.0 | 3.01× faster |
| integer operator.true divide | 3 elements, int64 | 834.8 | 277.3 | 3.01× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,322.0 | 439.0 | 3.01× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,693.0 | 1,226.0 | 3.01× faster |
| in-place floor divide | 3 elements | 940.0 | 312.0 | 3.01× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,795.5 | 2,587.0 | 3.01× faster |
| flatnonzero | 1,024 elements | 3,374.8 | 1,119.4 | 3.01× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,734.5 | 2,233.5 | 3.02× faster |
| integer operator.less equal | 3 elements, int64 | 425.5 | 141.1 | 3.02× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,908.4 | 4,943.2 | 3.02× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,291.0 | 428.0 | 3.02× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,562.5 | 1,512.0 | 3.02× faster |
| operator.divmod | 1,024 elements | 10,112.6 | 3,346.9 | 3.02× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,249.5 | 413.5 | 3.02× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,599.5 | 1,191.0 | 3.02× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,289.0 | 426.5 | 3.02× faster |
| Output reuse: radians | 512 × 3, float64 | 2,397.1 | 793.1 | 3.02× faster |
| expm1 | 1,024 elements | 7,444.7 | 2,461.3 | 3.02× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,226.5 | 405.0 | 3.03× faster |
| integer positive | 1,024 elements, int64 | 582.9 | 192.3 | 3.03× faster |
| operator.matmul | 1,024 elements | 900.4 | 297.0 | 3.03× faster |
| linspace: dtype=int64 | 512 samples | 6,707.2 | 2,212.0 | 3.03× faster |
| bool | scalar 3 | 255.7 | 84.3 | 3.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,467.5 | 1,472.5 | 3.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,591.0 | 7,103.5 | 3.04× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,403.5 | 461.5 | 3.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,720.0 | 1,550.0 | 3.05× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,323.5 | 434.5 | 3.05× faster |
| bool | scalar 1,024 | 255.7 | 83.9 | 3.05× faster |
| linspace: dtype=bool | 512 samples | 6,039.9 | 1,980.9 | 3.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,363.5 | 446.5 | 3.05× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,633.4 | 4,463.1 | 3.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,447.0 | 472.5 | 3.06× faster |
| integer divmod | 1,024 elements, int64 | 10,102.8 | 3,298.3 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,866.5 | 5,179.5 | 3.06× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 783.5 | 255.5 | 3.07× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,465.6 | 477.9 | 3.07× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,419.0 | 462.5 | 3.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,594.0 | 1,496.0 | 3.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,761.5 | 1,224.5 | 3.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,352.5 | 4,342.0 | 3.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,901.5 | 618.3 | 3.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,771.5 | 1,226.0 | 3.08× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,648.4 | 859.4 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,379.0 | 447.0 | 3.09× faster |
| in-place bitwise xor | 1,024 elements | 1,223.0 | 395.5 | 3.09× faster |
| Output reuse: minimum | 8 × 3, float64 | 643.1 | 207.9 | 3.09× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,490.0 | 4,358.5 | 3.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,134.0 | 1,012.5 | 3.10× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,036.5 | 334.6 | 3.10× faster |
| broadcast arrays | 3 elements | 1,112.1 | 358.8 | 3.10× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,335.5 | 430.5 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,517.5 | 1,455.5 | 3.10× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,382.0 | 1,733.0 | 3.11× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,264.0 | 407.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,946.5 | 1,270.0 | 3.11× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,343.0 | 1,718.5 | 3.11× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,587.0 | 1,153.5 | 3.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,426.0 | 6,880.5 | 3.11× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,377.3 | 442.1 | 3.12× faster |
| squared length | 1,024 elements | 717.1 | 229.8 | 3.12× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,328.5 | 425.5 | 3.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,331.0 | 425.5 | 3.13× faster |
| array equiv | 3 elements | 1,479.6 | 472.9 | 3.13× faster |
| eye | 2 × 2 | 1,057.6 | 337.0 | 3.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,311.0 | 417.5 | 3.14× faster |
| Output reuse: clip | 8 × 3, float64 | 1,896.4 | 603.6 | 3.14× faster |
| Arguments: take clip | 8 × 3, float64 | 1,033.4 | 328.9 | 3.14× faster |
| nanmin | 1,024 elements, finite/NaN | 2,805.6 | 892.3 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,927.5 | 1,249.0 | 3.14× faster |
| vecdot | 1,024 elements | 871.9 | 277.2 | 3.15× faster |
| distance | 1,024 elements | 2,377.8 | 755.6 | 3.15× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,404.5 | 1,717.0 | 3.15× faster |
| inner | 1,024 elements | 890.3 | 282.5 | 3.15× faster |
| Arguments: searchsorted right | 512 elements | 944.5 | 299.4 | 3.15× faster |
| stack | 1,024 elements | 2,602.8 | 823.5 | 3.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,266.0 | 5,773.0 | 3.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,261.0 | 5,769.0 | 3.17× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 660.2 | 208.4 | 3.17× faster |
| Output reuse: fmin | 8 × 3, float64 | 659.0 | 208.0 | 3.17× faster |
| linspace: dtype=float64 | 512 samples | 5,399.8 | 1,703.4 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,303.5 | 411.0 | 3.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,693.5 | 1,161.5 | 3.18× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 672.7 | 211.4 | 3.18× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,542.1 | 798.2 | 3.18× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 365.6 | 114.7 | 3.19× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 652.5 | 204.6 | 3.19× faster |
| array equal | 3 elements | 1,214.3 | 380.4 | 3.19× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,953.5 | 1,236.5 | 3.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,162.0 | 1,301.5 | 3.20× faster |
| 2D vector negation | pre-existing rows | 362.8 | 113.3 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,364.5 | 426.0 | 3.20× faster |
| deg2rad | 1,024 elements | 1,725.0 | 537.8 | 3.21× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,789.0 | 7,100.0 | 3.21× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,951.5 | 1,231.0 | 3.21× faster |
| radians | 1,024 elements | 1,730.0 | 537.9 | 3.22× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,564.5 | 1,107.5 | 3.22× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,073.0 | 1,884.5 | 3.22× faster |
| cumsum | 1,024 elements | 3,769.5 | 1,169.5 | 3.22× faster |
| all | 1,024 elements | 2,056.2 | 637.9 | 3.22× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,055.0 | 1,876.0 | 3.23× faster |
| Output reuse: maximum | 8 × 3, float64 | 657.7 | 203.6 | 3.23× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,037.5 | 7,125.5 | 3.23× faster |
| nanmax | 1,024 elements, finite/NaN | 2,862.0 | 885.1 | 3.23× faster |
| Array method: prod | 3 elements | 677.6 | 209.5 | 3.23× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,172.0 | 1,289.5 | 3.24× faster |
| round | 1,024 elements | 1,318.2 | 406.2 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,060.5 | 1,558.0 | 3.25× faster |
| Output reuse: fmax | 8 × 3, float64 | 656.2 | 202.0 | 3.25× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,499.1 | 461.1 | 3.25× faster |
| Array protocol: contains | 1,024 int64 elements | 1,854.2 | 569.9 | 3.25× faster |
| 3D vector negation | pre-existing rows | 363.5 | 111.6 | 3.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,350.5 | 414.5 | 3.26× faster |
| take | 3 elements | 821.8 | 251.8 | 3.26× faster |
| full | 1,024 elements | 983.4 | 301.3 | 3.26× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,322.0 | 405.0 | 3.26× faster |
| trace | 32 × 32 | 1,016.5 | 311.3 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,208.5 | 1,592.0 | 3.27× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,377.6 | 420.4 | 3.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,830.0 | 1,168.5 | 3.28× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,496.5 | 456.5 | 3.28× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,454.5 | 443.5 | 3.28× faster |
| diff | 3 elements | 1,711.4 | 521.7 | 3.28× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,198.0 | 1,279.5 | 3.28× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,868.0 | 569.2 | 3.28× faster |
| moveaxis | 1 × 3 | 2,050.9 | 624.3 | 3.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,554.0 | 1,386.0 | 3.29× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,060.3 | 930.6 | 3.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,433.5 | 435.5 | 3.29× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 787.0 | 239.0 | 3.29× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,188.5 | 1,271.5 | 3.29× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,832.0 | 1,162.5 | 3.30× faster |
| integer operator.positive | 1,024 elements, int64 | 606.2 | 183.8 | 3.30× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,093.5 | 1,240.0 | 3.30× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,272.0 | 385.0 | 3.30× faster |
| moveaxis | 16 × 64 | 2,065.5 | 625.0 | 3.30× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,936.9 | 585.9 | 3.31× faster |
| Array method: min | 3 elements | 540.4 | 163.2 | 3.31× faster |
| Array method: max | 3 elements | 539.1 | 162.8 | 3.31× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,457.2 | 7,987.5 | 3.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,432.0 | 431.5 | 3.32× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,502.0 | 452.4 | 3.32× faster |
| log10 | 1,024 elements | 9,355.1 | 2,813.9 | 3.32× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,145.1 | 2,147.0 | 3.33× faster |
| Arguments: index range | 8 × 3, float64 | 2,142.3 | 643.5 | 3.33× faster |
| trace | 1 × 3 | 968.9 | 290.7 | 3.33× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,312.0 | 393.0 | 3.34× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,590.5 | 1,374.0 | 3.34× faster |
| Output reuse: stack | 8 × 3, float64 | 2,179.1 | 650.8 | 3.35× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,116.0 | 1,228.5 | 3.35× faster |
| Output reuse: copysign | 8 × 3, float64 | 633.4 | 189.0 | 3.35× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,073.0 | 320.0 | 3.35× faster |
| Output reuse: less | 8 × 3, float64 | 635.8 | 189.4 | 3.36× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,134.0 | 5,697.0 | 3.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,932.0 | 1,466.0 | 3.36× faster |
| Array method: sum | 1,024 elements | 766.5 | 227.8 | 3.36× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,512.3 | 448.6 | 3.37× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,385.0 | 410.0 | 3.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,215.5 | 1,247.5 | 3.38× faster |
| full like | 1,024 elements | 1,155.8 | 342.0 | 3.38× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,563.3 | 3,414.9 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,083.0 | 1,500.5 | 3.39× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,479.0 | 5,451.5 | 3.39× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,407.0 | 415.0 | 3.39× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,522.4 | 448.0 | 3.40× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,181.1 | 935.1 | 3.40× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,622.3 | 476.4 | 3.41× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,962.4 | 869.4 | 3.41× faster |
| where(condition): 2d | 512 × 2 | 5,463.8 | 1,599.9 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,985.0 | 3,500.0 | 3.42× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,673.3 | 3,992.9 | 3.42× faster |
| ravel multi index | 3 elements | 902.5 | 263.5 | 3.43× faster |
| eye | 32 × 32 | 1,469.2 | 427.9 | 3.43× faster |
| Output reuse: greater equal | 8 × 3, float64 | 630.9 | 183.7 | 3.43× faster |
| rollaxis | 1 × 3 | 616.9 | 179.6 | 3.43× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,209.0 | 1,224.5 | 3.44× faster |
| isposinf | 1,024 elements | 2,200.0 | 639.8 | 3.44× faster |
| Output reuse: equal | 8 × 3, float64 | 633.1 | 183.9 | 3.44× faster |
| rollaxis | 16 × 64 | 619.8 | 179.9 | 3.45× faster |
| integer floor divide | 1,024 elements, int64 | 8,330.9 | 2,414.8 | 3.45× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,023.4 | 875.9 | 3.45× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,206.5 | 349.0 | 3.46× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,230.5 | 355.5 | 3.46× faster |
| operator.floordiv | 1,024 elements | 8,353.1 | 2,410.5 | 3.47× faster |
| Output reuse: positive | 512 × 3, float64 | 1,001.7 | 289.0 | 3.47× faster |
| Output reuse: less equal | 8 × 3, float64 | 633.5 | 182.5 | 3.47× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,456.5 | 419.5 | 3.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,414.5 | 407.0 | 3.48× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,247.0 | 358.5 | 3.48× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,754.5 | 1,364.5 | 3.48× faster |
| stack | 3 elements | 1,793.2 | 514.5 | 3.49× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,739.0 | 1,071.9 | 3.49× faster |
| Output reuse: not equal | 8 × 3, float64 | 641.0 | 183.6 | 3.49× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,513.0 | 5,588.5 | 3.49× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,393.0 | 398.8 | 3.49× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,918.5 | 1,408.0 | 3.49× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,046.5 | 6,014.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,229.5 | 350.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,014.0 | 3,418.0 | 3.51× faster |
| Output reuse: sum | 512 × 3, float64 | 9,057.6 | 2,573.4 | 3.52× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,931.0 | 1,400.5 | 3.52× faster |
| sin out | 512 elements | 3,961.6 | 1,122.5 | 3.53× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,475.0 | 417.0 | 3.54× faster |
| linspace: retstep=True | 512 samples | 5,066.8 | 1,432.2 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,754.5 | 3,315.0 | 3.55× faster |
| cross | 1,024 × 3 | 22,777.4 | 6,421.9 | 3.55× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,901.9 | 536.0 | 3.55× faster |
| intp | scalar 3 | 289.6 | 81.6 | 3.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,441.0 | 406.0 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,824.5 | 3,610.5 | 3.55× faster |
| int64 | scalar 1,024 | 290.2 | 81.7 | 3.55× faster |
| Output reuse: greater | 8 × 3, float64 | 640.9 | 180.4 | 3.55× faster |
| in-place power | 3 elements | 490.5 | 138.0 | 3.55× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,409.5 | 395.5 | 3.56× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,569.6 | 720.5 | 3.57× faster |
| intp | scalar 1,024 | 290.0 | 81.3 | 3.57× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,890.2 | 1,090.4 | 3.57× faster |
| in-place left shift | 1,024 elements | 1,231.0 | 345.0 | 3.57× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,855.5 | 5,561.5 | 3.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,713.5 | 1,319.5 | 3.57× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,576.0 | 6,014.0 | 3.59× faster |
| int64 | scalar 3 | 289.6 | 80.7 | 3.59× faster |
| sin | 1,024 elements | 6,776.7 | 1,887.0 | 3.59× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,398.0 | 388.3 | 3.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,567.5 | 1,546.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,616.5 | 1,832.0 | 3.61× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,545.0 | 1,812.0 | 3.61× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,528.0 | 7,620.5 | 3.61× faster |
| ix  | 1,024 elements | 1,927.8 | 533.2 | 3.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,577.5 | 1,541.0 | 3.62× faster |
| Array protocol: iter | 1,024 int64 elements | 28,401.6 | 7,845.9 | 3.62× faster |
| Output reuse: argmax | 8 × 3, float64 | 950.8 | 262.6 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,781.0 | 3,253.5 | 3.62× faster |
| in-place bitwise or | 1,024 elements | 1,209.5 | 334.0 | 3.62× faster |
| rad2deg | 1,024 elements | 1,732.8 | 478.2 | 3.62× faster |
| Output reuse: cos | 512 × 3, float64 | 10,721.3 | 2,957.3 | 3.63× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,917.0 | 6,042.5 | 3.63× faster |
| degrees | 1,024 elements | 1,729.4 | 476.6 | 3.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,653.5 | 1,281.0 | 3.63× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,420.7 | 664.4 | 3.64× faster |
| Array method: any | 3 elements | 1,186.9 | 325.5 | 3.65× faster |
| in-place bitwise and | 1,024 elements | 1,194.5 | 327.5 | 3.65× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,654.0 | 1,276.0 | 3.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,675.5 | 5,940.5 | 3.65× faster |
| Output reuse: argmin | 8 × 3, float64 | 958.7 | 262.1 | 3.66× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,538.0 | 1,240.5 | 3.66× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,617.0 | 1,532.5 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,253.5 | 614.5 | 3.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,866.5 | 3,488.0 | 3.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,831.0 | 1,308.5 | 3.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,896.5 | 3,493.0 | 3.69× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,189.1 | 321.9 | 3.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,073.5 | 3,536.0 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,736.0 | 3,170.0 | 3.70× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,553.0 | 1,228.5 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,492.5 | 3,100.5 | 3.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,573.5 | 1,233.5 | 3.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,546.5 | 1,225.5 | 3.71× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,186.6 | 319.8 | 3.71× faster |
| Arguments: fromiter count | 512 Python integers | 10,347.2 | 2,787.9 | 3.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,562.0 | 1,229.0 | 3.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,561.0 | 1,226.5 | 3.72× faster |
| linspace: endpoint=False | 512 samples | 4,676.4 | 1,257.0 | 3.72× faster |
| hstack | 1,024 elements | 1,971.9 | 529.1 | 3.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,640.0 | 1,513.0 | 3.73× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,102.0 | 295.0 | 3.74× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,739.0 | 3,135.5 | 3.74× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,795.0 | 1,013.3 | 3.75× faster |
| ix  | 3 elements | 1,937.8 | 517.0 | 3.75× faster |
| amin | 1,024 elements | 1,467.6 | 391.2 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,645.0 | 1,238.0 | 3.75× faster |
| Output reuse: sin | 512 × 3, float64 | 10,293.3 | 2,742.2 | 3.75× faster |
| cos | 1,024 elements | 7,584.2 | 2,019.6 | 3.76× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,595.5 | 685.5 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,334.5 | 2,989.5 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,910.5 | 1,292.5 | 3.80× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,030.0 | 534.3 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,169.5 | 3,201.0 | 3.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,673.5 | 5,167.0 | 3.81× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,052.0 | 1,062.0 | 3.82× faster |
| Output reuse: tan | 512 × 3, float64 | 11,085.9 | 2,904.5 | 3.82× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,651.9 | 432.4 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,329.5 | 3,209.5 | 3.84× faster |
| outer | 1,024 elements | 11,989.0 | 3,117.2 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,983.5 | 3,632.0 | 3.85× faster |
| expand dims | 3 elements | 1,257.9 | 326.6 | 3.85× faster |
| expand dims | 1,024 elements | 1,254.8 | 325.7 | 3.85× faster |
| Arguments: searchsorted right | 8 elements | 918.7 | 238.1 | 3.86× faster |
| identity | 2 × 2 | 1,402.6 | 362.3 | 3.87× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,040.0 | 1,040.5 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,164.5 | 1,328.0 | 3.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,559.0 | 1,428.5 | 3.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,676.0 | 3,513.0 | 3.89× faster |
| meshgrid | two 32-element vectors | 11,115.4 | 2,854.1 | 3.89× faster |
| fromiter | 1,024 elements | 19,993.5 | 5,131.9 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,934.0 | 1,522.5 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,827.0 | 1,494.5 | 3.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,373.5 | 2,912.5 | 3.91× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,293.0 | 1,353.5 | 3.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,406.0 | 3,153.0 | 3.93× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,496.0 | 379.0 | 3.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,938.0 | 3,530.5 | 3.95× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,223.5 | 1,069.0 | 3.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,559.0 | 1,657.5 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,204.0 | 2,830.5 | 3.96× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,877.5 | 3,502.5 | 3.96× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,957.2 | 998.1 | 3.96× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,242.0 | 311.5 | 3.99× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,352.5 | 1,087.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,777.5 | 1,692.0 | 4.01× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,527.4 | 880.2 | 4.01× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,580.0 | 3,129.0 | 4.02× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,687.5 | 1,413.5 | 4.02× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,553.1 | 2,364.9 | 4.04× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,359.5 | 584.0 | 4.04× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 863.6 | 213.4 | 4.05× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 872.8 | 215.3 | 4.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,317.0 | 2,775.5 | 4.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,947.5 | 1,458.5 | 4.08× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,665.6 | 2,363.5 | 4.09× faster |
| clip | 1,024 elements | 2,382.6 | 582.3 | 4.09× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,226.5 | 543.5 | 4.10× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,487.8 | 606.8 | 4.10× faster |
| bincount | 1,024 elements | 1,272.7 | 310.2 | 4.10× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,757.5 | 670.5 | 4.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,843.5 | 4,823.5 | 4.11× faster |
| Output reuse: right shift | 8 × 3, int64 | 732.4 | 177.7 | 4.12× faster |
| positive | 1,024 elements | 804.7 | 195.0 | 4.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,280.0 | 3,217.5 | 4.13× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,070.2 | 2,439.1 | 4.13× faster |
| 2D vector addition | indexed row, tuple as left operand | 905.5 | 219.2 | 4.13× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,699.5 | 653.0 | 4.13× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,163.1 | 281.1 | 4.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,303.5 | 2,728.5 | 4.14× faster |
| tan | 1,024 elements | 8,314.2 | 2,005.7 | 4.15× faster |
| determinant | 32 × 32 | 9,637.6 | 2,320.7 | 4.15× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,404.5 | 1,299.0 | 4.16× faster |
| identity | 32 × 32 | 1,885.5 | 452.8 | 4.16× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,386.5 | 572.5 | 4.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,564.0 | 615.0 | 4.17× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,197.2 | 287.1 | 4.17× faster |
| Output reuse: var | 512 × 3, float64 | 28,505.6 | 6,829.7 | 4.17× faster |
| linalg.det | 32 × 32 | 9,631.1 | 2,305.2 | 4.18× faster |
| ones | 1,024 elements | 1,075.0 | 257.2 | 4.18× faster |
| full like | 3 elements | 879.6 | 210.3 | 4.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,482.5 | 3,223.0 | 4.18× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 904.0 | 215.8 | 4.19× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,235.5 | 1,249.5 | 4.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,070.5 | 3,118.5 | 4.19× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,682.5 | 640.0 | 4.19× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,627.0 | 626.5 | 4.19× faster |
| Output reuse: std | 512 × 3, float64 | 29,516.0 | 7,029.0 | 4.20× faster |
| Output reuse: left shift | 8 × 3, int64 | 726.0 | 172.8 | 4.20× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,294.0 | 545.5 | 4.21× faster |
| Array protocol: iter | 3 int64 elements | 585.6 | 139.1 | 4.21× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,758.3 | 2,075.7 | 4.22× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,521.5 | 597.0 | 4.22× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,288.5 | 541.5 | 4.23× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,389.0 | 564.0 | 4.24× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,183.0 | 279.2 | 4.24× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 913.5 | 215.5 | 4.24× faster |
| broadcast shapes | 3 elements | 1,163.3 | 274.1 | 4.24× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,537.0 | 596.5 | 4.25× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 920.5 | 216.4 | 4.25× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,424.5 | 1,744.2 | 4.26× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,524.5 | 593.0 | 4.26× faster |
| 3D vector addition | indexed row, tuple as left operand | 942.2 | 221.3 | 4.26× faster |
| broadcast shapes | 1,024 elements | 1,165.7 | 273.5 | 4.26× faster |
| 2D vector addition | indexed row, tuple as right operand | 911.3 | 213.4 | 4.27× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 906.5 | 211.6 | 4.28× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 907.6 | 211.6 | 4.29× faster |
| repeat | 3 elements | 845.0 | 196.8 | 4.29× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,867.5 | 5,791.5 | 4.29× faster |
| amax | 1,024 elements | 1,487.1 | 346.3 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,364.0 | 550.5 | 4.29× faster |
| 3D vector addition | indexed row, tuple as right operand | 919.0 | 213.9 | 4.30× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,358.8 | 3,105.4 | 4.30× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,513.5 | 584.0 | 4.30× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 898.8 | 208.1 | 4.32× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 942.3 | 217.6 | 4.33× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 792.5 | 183.0 | 4.33× faster |
| full | 3 elements | 725.6 | 167.5 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,457.5 | 567.0 | 4.33× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,716.2 | 6,621.6 | 4.34× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,704.0 | 1,545.0 | 4.34× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,379.0 | 3,081.5 | 4.34× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,397.0 | 321.0 | 4.35× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 947.9 | 217.8 | 4.35× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,596.0 | 596.0 | 4.36× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,611.0 | 599.0 | 4.36× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,387.0 | 318.0 | 4.36× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,448.0 | 561.0 | 4.36× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,362.1 | 540.9 | 4.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,058.5 | 928.5 | 4.37× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,032.9 | 693.6 | 4.37× faster |
| integer maximum | 3 elements, int64 | 627.4 | 143.1 | 4.38× faster |
| broadcast to | 1,024 elements | 2,023.0 | 461.4 | 4.38× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,776.5 | 6,788.1 | 4.39× faster |
| Arguments: var correction | 512 × 3, float64 | 28,796.1 | 6,563.8 | 4.39× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 936.0 | 213.3 | 4.39× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,773.1 | 6,538.0 | 4.40× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,616.0 | 594.0 | 4.40× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,586.0 | 1,948.4 | 4.41× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,556.5 | 580.0 | 4.41× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,953.0 | 5,887.6 | 4.41× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,335.0 | 528.5 | 4.42× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,581.5 | 584.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,412.0 | 545.0 | 4.43× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 930.4 | 210.1 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,603.5 | 587.0 | 4.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,228.0 | 502.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,682.0 | 604.0 | 4.44× faster |
| interp.unordered | 1,024 elements | 61,880.9 | 13,930.1 | 4.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,345.0 | 527.5 | 4.45× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,460.0 | 553.0 | 4.45× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,473.5 | 556.0 | 4.45× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,428.0 | 545.0 | 4.46× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 949.3 | 213.0 | 4.46× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,289.5 | 513.5 | 4.46× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,663.0 | 596.5 | 4.46× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,346.0 | 525.0 | 4.47× faster |
| broadcast to | 3 elements | 2,060.9 | 460.6 | 4.47× faster |
| Arguments: std correction | 512 × 3, float64 | 29,762.5 | 6,635.8 | 4.49× faster |
| Output reuse: mean | 512 × 3, float64 | 11,561.9 | 2,574.6 | 4.49× faster |
| interp | 1,024 elements | 7,285.9 | 1,620.4 | 4.50× faster |
| where | 3 elements | 784.4 | 174.4 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,546.0 | 566.0 | 4.50× faster |
| Array protocol: repr | 1,024 int64 elements | 29,736.4 | 6,609.9 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,414.5 | 536.5 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,458.5 | 545.5 | 4.51× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,103.5 | 2,682.6 | 4.51× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,096.9 | 6,665.7 | 4.52× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,521.5 | 557.5 | 4.52× faster |
| Array method: any | 1,024 elements | 1,466.3 | 323.9 | 4.53× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,489.5 | 549.5 | 4.53× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,765.5 | 6,336.0 | 4.54× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,658.0 | 1,023.5 | 4.55× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,481.5 | 545.0 | 4.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,825.0 | 1,059.5 | 4.55× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,640.0 | 579.5 | 4.56× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,389.5 | 305.0 | 4.56× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 896.5 | 196.5 | 4.56× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,813.0 | 6,315.0 | 4.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,870.0 | 848.0 | 4.56× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,277.5 | 279.5 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,370.5 | 518.0 | 4.58× faster |
| vecdot | 3 elements | 714.0 | 155.7 | 4.59× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,664.5 | 581.0 | 4.59× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,445.0 | 533.0 | 4.59× faster |
| unique: return index | 512 elements | 14,557.4 | 3,172.6 | 4.59× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,529.5 | 550.5 | 4.59× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,912.5 | 632.0 | 4.61× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 654.3 | 141.8 | 4.61× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,929.3 | 418.1 | 4.61× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,584.0 | 559.0 | 4.62× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,422.0 | 307.5 | 4.62× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,551.5 | 551.5 | 4.63× faster |
| ones like | 1,024 elements | 1,381.1 | 297.8 | 4.64× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,936.7 | 417.6 | 4.64× faster |
| 2D vector subtraction | existing row, tuple as left operand | 668.3 | 144.1 | 4.64× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,725.0 | 587.5 | 4.64× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,915.6 | 628.2 | 4.64× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,503.0 | 539.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,438.0 | 525.0 | 4.64× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,512.1 | 755.7 | 4.65× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,059.0 | 5,820.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,522.5 | 542.5 | 4.65× faster |
| ravel multi index | 1,024 elements | 5,897.0 | 1,267.4 | 4.65× faster |
| fabs | 1,024 elements | 1,778.1 | 382.1 | 4.65× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,219.9 | 1,121.6 | 4.65× faster |
| 2D vector addition | existing row, tuple as left operand | 672.1 | 144.4 | 4.65× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,360.5 | 5,878.0 | 4.65× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 908.0 | 195.0 | 4.66× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,762.5 | 1,237.0 | 4.66× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,533.5 | 543.5 | 4.66× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,804.5 | 600.0 | 4.67× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,595.5 | 769.0 | 4.68× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 909.5 | 194.5 | 4.68× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,293.0 | 488.5 | 4.69× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,865.2 | 395.6 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,504.5 | 531.0 | 4.72× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,550.0 | 540.5 | 4.72× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,017.1 | 427.5 | 4.72× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 948.7 | 201.0 | 4.72× faster |
| matmul | 3 elements | 744.1 | 157.6 | 4.72× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,782.0 | 589.0 | 4.72× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,327.0 | 491.5 | 4.73× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,751.0 | 581.0 | 4.73× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,701.5 | 570.5 | 4.74× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,242.0 | 1,106.6 | 4.74× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,575.5 | 543.5 | 4.74× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,713.0 | 572.5 | 4.74× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 679.1 | 143.3 | 4.74× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,138.0 | 5,513.0 | 4.74× faster |
| 2D vector subtraction | existing row, tuple as right operand | 666.4 | 140.5 | 4.74× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,399.0 | 1,138.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,735.5 | 1,207.5 | 4.75× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,040.5 | 5,481.5 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,520.0 | 1,159.0 | 4.76× faster |
| 2D vector addition | existing row, tuple as right operand | 670.7 | 140.8 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,528.5 | 1,158.0 | 4.77× faster |
| array split | 1,024 elements | 5,585.0 | 1,165.2 | 4.79× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,776.0 | 579.0 | 4.79× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,642.0 | 551.0 | 4.79× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,268.0 | 473.0 | 4.79× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 687.6 | 143.4 | 4.79× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 670.5 | 139.5 | 4.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,204.0 | 1,082.5 | 4.81× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,689.0 | 559.0 | 4.81× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,922.0 | 813.5 | 4.82× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,620.5 | 543.5 | 4.82× faster |
| 3D vector addition | existing row, tuple as left operand | 703.2 | 145.7 | 4.83× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 658.9 | 136.3 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,360.0 | 488.0 | 4.84× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,169.0 | 241.5 | 4.84× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,447.5 | 505.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,426.0 | 500.5 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,354.0 | 485.5 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,478.5 | 511.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,904.0 | 1,216.5 | 4.85× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,055.5 | 1,247.5 | 4.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,041.5 | 1,243.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,440.0 | 502.0 | 4.86× faster |
| 3D vector subtraction | existing row, tuple as left operand | 705.7 | 145.1 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,570.5 | 528.5 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,504.0 | 514.5 | 4.87× faster |
| Output reuse: stack | 512 × 3, float64 | 7,014.2 | 1,440.2 | 4.87× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,635.0 | 540.0 | 4.88× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,537.1 | 724.1 | 4.88× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 707.6 | 144.7 | 4.89× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,330.5 | 272.0 | 4.89× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,821.0 | 576.5 | 4.89× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,437.0 | 498.0 | 4.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,217.0 | 861.5 | 4.89× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,496.0 | 509.0 | 4.90× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,553.0 | 1,131.5 | 4.91× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,342.5 | 477.0 | 4.91× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,713.5 | 552.5 | 4.91× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,544.0 | 516.0 | 4.93× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,336.5 | 271.0 | 4.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,601.5 | 527.5 | 4.93× faster |
| outer | 3 elements | 1,716.5 | 348.0 | 4.93× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,678.5 | 543.0 | 4.93× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,075.1 | 825.6 | 4.94× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,649.7 | 535.9 | 4.94× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,515.5 | 508.0 | 4.95× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,908.5 | 991.0 | 4.95× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,707.5 | 546.5 | 4.95× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,678.9 | 540.7 | 4.95× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,687.0 | 542.0 | 4.96× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,315.5 | 1,071.0 | 4.96× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,643.0 | 532.5 | 4.96× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,971.5 | 1,202.0 | 4.97× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,641.5 | 1,135.0 | 4.97× faster |
| 3D vector subtraction | existing row, tuple as right operand | 701.4 | 141.0 | 4.97× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,174.0 | 1,039.0 | 4.98× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,653.5 | 532.5 | 4.98× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,651.5 | 532.0 | 4.98× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,932.1 | 587.5 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,810.0 | 563.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.5 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,525.5 | 1,104.5 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,759.5 | 1,151.0 | 5.00× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 706.1 | 141.0 | 5.01× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,976.0 | 1,193.0 | 5.01× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 691.5 | 137.9 | 5.01× faster |
| 3D vector addition | existing row, tuple as right operand | 708.7 | 141.3 | 5.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,181.0 | 235.0 | 5.03× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,656.0 | 528.0 | 5.03× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,197.5 | 237.5 | 5.04× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,032.0 | 204.5 | 5.05× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,494.5 | 1,084.5 | 5.07× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,017.0 | 200.5 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,823.0 | 556.5 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,994.5 | 1,181.5 | 5.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,554.0 | 503.0 | 5.08× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,219.5 | 240.0 | 5.08× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,214.0 | 238.5 | 5.09× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,010.4 | 787.7 | 5.09× faster |
| linspace | 1,024 elements | 5,084.2 | 998.0 | 5.09× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,372.4 | 1,838.8 | 5.10× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,438.0 | 281.5 | 5.11× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,472.0 | 1,266.5 | 5.11× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,210.0 | 236.5 | 5.12× faster |
| Array method: sum | 3 elements | 531.0 | 103.2 | 5.15× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,995.5 | 1,164.0 | 5.15× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,278.5 | 248.0 | 5.16× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,191.5 | 231.0 | 5.16× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,771.0 | 536.5 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,758.0 | 533.5 | 5.17× faster |
| split | 1,024 elements | 6,337.5 | 1,224.7 | 5.17× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,248.5 | 241.0 | 5.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,915.0 | 948.5 | 5.18× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,699.5 | 520.5 | 5.19× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,487.0 | 479.5 | 5.19× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,075.5 | 1,170.5 | 5.19× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,767.5 | 533.0 | 5.19× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,828.5 | 544.5 | 5.19× faster |
| integer operator.matmul | 3 elements, int64 | 712.5 | 137.0 | 5.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,567.0 | 493.5 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,590.0 | 497.5 | 5.21× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,588.5 | 496.5 | 5.21× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,586.5 | 496.0 | 5.21× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,635.5 | 505.0 | 5.22× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,297.5 | 248.5 | 5.22× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,481.0 | 283.5 | 5.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,747.5 | 525.5 | 5.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.5 | 514.5 | 5.25× faster |
| arctan2 | 1,024 elements | 16,651.1 | 3,171.1 | 5.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,511.0 | 477.0 | 5.26× faster |
| zeros like: dtype=bool | 8 elements | 1,047.7 | 198.6 | 5.28× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,308.5 | 247.4 | 5.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,048.5 | 1,143.5 | 5.29× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,254.5 | 237.0 | 5.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,630.5 | 496.5 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,661.0 | 502.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,654.0 | 1,066.5 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,824.5 | 532.5 | 5.30× faster |
| meshgrid | two 3-element vectors | 10,200.0 | 1,920.7 | 5.31× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,682.0 | 505.0 | 5.31× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,265.5 | 4,559.5 | 5.32× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,729.0 | 512.5 | 5.32× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,761.8 | 705.0 | 5.34× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,676.0 | 501.0 | 5.34× faster |
| array split | 3 elements | 4,979.8 | 932.1 | 5.34× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,914.0 | 919.5 | 5.34× faster |
| split | 3 elements | 5,539.6 | 1,033.2 | 5.36× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,712.5 | 505.5 | 5.37× faster |
| around | 3 elements | 939.6 | 173.9 | 5.40× faster |
| Output reuse: argmax | 512 × 3, float64 | 5,028.9 | 929.3 | 5.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,992.0 | 1,107.0 | 5.41× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,534.0 | 468.0 | 5.41× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,194.0 | 7,604.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,148.5 | 950.0 | 5.42× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,336.0 | 431.0 | 5.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,786.0 | 1,251.5 | 5.42× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,607.0 | 479.5 | 5.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,434.5 | 447.5 | 5.44× faster |
| sinh | 1,024 elements | 13,891.3 | 2,546.4 | 5.46× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,766.5 | 504.5 | 5.48× faster |
| Array method: mean | 1,024 elements | 2,349.7 | 428.4 | 5.48× faster |
| searchsorted | 3 elements | 882.5 | 160.4 | 5.50× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,616.5 | 1,560.3 | 5.52× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,408.5 | 436.0 | 5.52× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,398.0 | 434.0 | 5.53× faster |
| zeros like: dtype=bool | 512 elements | 1,101.3 | 198.6 | 5.55× faster |
| argsort | 3 elements, non-monotonic | 1,137.6 | 204.5 | 5.56× faster |
| Arguments: interp period | 8 elements | 9,146.4 | 1,639.3 | 5.58× faster |
| zeros like: dtype=float | 8 elements | 1,064.9 | 190.1 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,537.0 | 452.5 | 5.61× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,199.7 | 748.9 | 5.61× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,592.5 | 462.0 | 5.61× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,406.4 | 428.6 | 5.61× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,575.5 | 458.5 | 5.62× faster |
| array | 1,024 elements | 29,992.2 | 5,338.7 | 5.62× faster |
| zeros like: dtype=int | 512 elements | 1,271.0 | 225.8 | 5.63× faster |
| zeros like: dtype=int | 8 elements | 1,058.7 | 187.9 | 5.63× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,728.5 | 484.0 | 5.64× faster |
| zeros like: dtype=float | 512 elements | 1,269.0 | 223.5 | 5.68× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,741.0 | 482.5 | 5.68× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,374.5 | 416.5 | 5.70× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,783.0 | 7,150.0 | 5.70× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,768.0 | 485.0 | 5.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,858.0 | 847.0 | 5.74× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,877.2 | 500.8 | 5.75× faster |
| argmin | 3 elements | 875.8 | 152.3 | 5.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,799.5 | 831.5 | 5.77× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,761.0 | 820.5 | 5.80× faster |
| Array method: all | 3 elements | 997.8 | 171.8 | 5.81× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,342.5 | 401.5 | 5.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,518.0 | 431.5 | 5.84× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,468.0 | 422.5 | 5.84× faster |
| argmax | 3 elements | 892.2 | 152.6 | 5.85× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,058.5 | 3,597.2 | 5.85× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,360.0 | 403.0 | 5.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,803.5 | 820.0 | 5.86× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,991.5 | 1,019.2 | 5.88× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,433.0 | 411.5 | 5.91× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,984.1 | 3,877.5 | 5.93× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,559.5 | 430.5 | 5.95× faster |
| isclose | 1,024 elements | 16,680.2 | 2,805.3 | 5.95× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,143.8 | 11,344.9 | 6.01× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,946.0 | 819.0 | 6.04× faster |
| interp.periodic | 3 elements | 8,918.8 | 1,476.5 | 6.04× faster |
| operator.matmul | 3 elements | 776.6 | 127.3 | 6.10× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,407.5 | 393.5 | 6.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,802.5 | 781.5 | 6.15× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,175.6 | 3,273.4 | 6.16× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,275.1 | 2,958.0 | 6.18× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,831.6 | 11,120.0 | 6.19× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,521.7 | 566.3 | 6.22× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,497.2 | 401.4 | 6.22× faster |
| hstack | 3 elements | 1,186.3 | 190.5 | 6.23× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,374.6 | 862.2 | 6.23× faster |
| 2D vector cross product | pre-existing rows | 444.6 | 71.2 | 6.24× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,153.0 | 822.5 | 6.27× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,779.5 | 5,807.0 | 6.33× faster |
| inner | 3 elements | 738.6 | 116.3 | 6.35× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,803.5 | 756.0 | 6.35× faster |
| Output reuse: take | 512 × 3, float64 | 3,686.0 | 580.1 | 6.35× faster |
| Array method: mean | 3 elements | 1,910.2 | 300.5 | 6.36× faster |
| in-place left shift | 3 elements | 904.0 | 140.5 | 6.43× faster |
| ptp | 3 elements | 1,995.2 | 305.5 | 6.53× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,916.9 | 9,474.3 | 6.54× faster |
| in-place bitwise and | 3 elements | 911.5 | 139.0 | 6.56× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,276.9 | 648.9 | 6.59× faster |
| in-place right shift | 3 elements | 944.5 | 143.0 | 6.60× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,155.7 | 475.3 | 6.64× faster |
| ones like | 3 elements | 1,076.4 | 161.7 | 6.66× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,023.4 | 1,950.0 | 6.68× faster |
| in-place bitwise xor | 3 elements | 928.5 | 139.0 | 6.68× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,818.5 | 570.0 | 6.70× faster |
| std | 1,024 elements | 10,858.9 | 1,615.4 | 6.72× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,308.2 | 9,379.2 | 6.75× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,342.4 | 345.9 | 6.77× faster |
| sum | 1,024 elements | 1,602.0 | 234.7 | 6.83× faster |
| linspace: dtype=int64 | 8 samples | 5,421.9 | 792.1 | 6.84× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,916.5 | 571.0 | 6.86× faster |
| in-place bitwise or | 3 elements | 954.5 | 138.5 | 6.89× faster |
| tile | 1,024 elements | 2,841.5 | 411.8 | 6.90× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,609.6 | 233.1 | 6.91× faster |
| zeros like | 1,024 elements | 1,235.3 | 177.7 | 6.95× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,935.5 | 564.5 | 6.97× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,521.5 | 361.5 | 6.98× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,881.2 | 269.1 | 6.99× faster |
| indices | 2 × 2 | 2,215.5 | 316.2 | 7.01× faster |
| Output reuse: amin | 512 × 3, float64 | 18,950.0 | 2,702.3 | 7.01× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,561.7 | 1,361.5 | 7.02× faster |
| cumsum | 3 elements | 1,300.7 | 183.6 | 7.08× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,690.2 | 936.1 | 7.15× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,368.5 | 330.5 | 7.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,939.0 | 407.0 | 7.22× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,473.1 | 617.1 | 7.25× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,524.3 | 486.2 | 7.25× faster |
| isneginf | 3 elements | 1,220.0 | 168.2 | 7.25× faster |
| Output reuse: sum | 8 × 3, float64 | 1,973.9 | 271.3 | 7.28× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,971.6 | 2,735.3 | 7.30× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,680.3 | 228.2 | 7.36× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,805.3 | 244.6 | 7.38× faster |
| round | 3 elements | 972.7 | 131.1 | 7.42× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,497.5 | 1,540.5 | 7.46× faster |
| ones | 3 elements | 790.4 | 105.6 | 7.48× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,541.9 | 204.8 | 7.53× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,022.5 | 399.5 | 7.57× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,572.3 | 4,157.5 | 7.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,556.0 | 336.5 | 7.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,970.5 | 391.0 | 7.60× faster |
| Arguments: unique options | 512 elements | 31,433.4 | 4,125.2 | 7.62× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,452.0 | 320.5 | 7.65× faster |
| 2D vector dot product | pre-existing rows | 531.8 | 69.5 | 7.65× faster |
| random.uniform | 3 elements | 1,681.0 | 219.3 | 7.67× faster |
| 3D vector dot product | pre-existing rows | 533.6 | 69.6 | 7.67× faster |
| dot | 3 elements | 533.6 | 69.5 | 7.68× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,493.5 | 323.5 | 7.71× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,279.5 | 164.9 | 7.76× faster |
| Output reuse: prod | 512 × 3, float64 | 8,723.5 | 1,121.1 | 7.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,533.5 | 325.5 | 7.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,387.5 | 306.5 | 7.79× faster |
| diagflat | 32 elements | 4,097.4 | 525.6 | 7.80× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,592.1 | 588.4 | 7.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,679.0 | 340.0 | 7.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,810.0 | 608.9 | 7.90× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,474.1 | 564.4 | 7.93× faster |
| Output reuse: take | 8 × 3, float64 | 1,574.5 | 197.9 | 7.96× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,693.5 | 338.0 | 7.97× faster |
| Output reuse: prod | 8 × 3, float64 | 1,942.8 | 242.7 | 8.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,752.0 | 343.5 | 8.01× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,316.5 | 3,396.5 | 8.04× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,672.5 | 207.8 | 8.05× faster |
| clip | 3 elements | 1,809.1 | 223.4 | 8.10× faster |
| Output reuse: amax | 512 × 3, float64 | 18,896.6 | 2,328.5 | 8.12× faster |
| nansum | 1,024 elements, finite/NaN | 7,169.5 | 877.7 | 8.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,494.5 | 304.5 | 8.19× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,444.2 | 175.8 | 8.22× faster |
| Output reuse: amin | 8 × 3, float64 | 2,176.1 | 264.8 | 8.22× faster |
| unique: return index | 8 elements | 4,561.9 | 554.8 | 8.22× faster |
| zeros like | 3 elements | 944.1 | 114.6 | 8.24× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,387.0 | 289.0 | 8.26× faster |
| Output reuse: amax | 8 × 3, float64 | 2,137.3 | 258.2 | 8.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,551.0 | 303.0 | 8.42× faster |
| any | 3 elements | 1,780.0 | 210.8 | 8.44× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,582.7 | 186.7 | 8.48× faster |
| Output reuse: all | 8 × 3, float64 | 2,029.2 | 238.5 | 8.51× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,382.5 | 280.0 | 8.51× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,969.5 | 2,304.9 | 8.66× faster |
| mean | 1,024 elements | 2,650.3 | 305.7 | 8.67× faster |
| diagflat | 3 elements | 3,771.4 | 434.2 | 8.69× faster |
| prod | 3 elements | 1,344.9 | 154.1 | 8.73× faster |
| Output reuse: any | 8 × 3, float64 | 2,034.4 | 231.4 | 8.79× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,094.3 | 578.9 | 8.80× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,420.8 | 2,300.6 | 8.88× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,776.0 | 312.0 | 8.90× faster |
| 3D vector squared length | pre-existing rows | 580.6 | 64.8 | 8.96× faster |
| squared length | 3 elements | 581.5 | 64.7 | 8.99× faster |
| linspace: dtype=float64 | 8 samples | 4,678.3 | 520.2 | 8.99× faster |
| 2D vector squared length | pre-existing rows | 579.4 | 64.4 | 9.00× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,901.5 | 2,210.3 | 9.00× faster |
| isposinf | 3 elements | 1,575.2 | 173.4 | 9.08× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,220.3 | 2,216.2 | 9.12× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,587.0 | 282.0 | 9.17× faster |
| linalg.det | 3 × 3 | 2,427.7 | 264.1 | 9.19× faster |
| determinant | 3 × 3 | 2,418.4 | 261.9 | 9.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,640.0 | 1,689.0 | 9.26× faster |
| linspace: dtype=bool | 8 samples | 5,123.4 | 548.8 | 9.34× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,969.0 | 3,094.0 | 9.36× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,779.2 | 187.8 | 9.47× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,207.4 | 547.7 | 9.51× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,075.9 | 636.0 | 9.55× faster |
| cumprod | 3 elements | 1,307.3 | 136.7 | 9.56× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,599.5 | 271.0 | 9.59× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,223.7 | 6,514.9 | 9.70× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,618.3 | 166.6 | 9.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,285.5 | 1,563.5 | 9.78× faster |
| Output reuse: all | 512 × 3, float64 | 8,623.1 | 881.8 | 9.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,318.0 | 1,566.0 | 9.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,322.5 | 1,565.0 | 9.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,292.5 | 1,557.0 | 9.82× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,111.5 | 518.1 | 9.87× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,298.2 | 6,449.5 | 9.97× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,986.9 | 198.4 | 10.01× faster |
| any | 1,024 elements | 2,126.4 | 210.7 | 10.09× faster |
| linspace: endpoint=False | 8 samples | 3,916.2 | 387.0 | 10.12× faster |
| linspace: retstep=True | 8 samples | 4,295.9 | 417.1 | 10.30× faster |
| allclose | 1,024 elements | 18,787.4 | 1,812.0 | 10.37× faster |
| Output reuse: any | 512 × 3, float64 | 7,669.9 | 731.8 | 10.48× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,007.8 | 5,767.7 | 10.58× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,166.0 | 6,532.2 | 10.59× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,884.2 | 5,728.7 | 10.63× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,591.0 | 6,457.1 | 10.78× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,916.0 | 5,741.7 | 10.78× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,912.4 | 268.1 | 10.86× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,303.0 | 1,405.5 | 10.89× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,949.1 | 270.8 | 10.89× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,621.9 | 5,804.8 | 10.96× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,557.9 | 5,763.1 | 11.03× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,845.7 | 346.8 | 11.09× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,091.1 | 5,761.3 | 11.12× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,053.8 | 5,725.3 | 11.19× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,827.0 | 341.8 | 11.20× faster |
| amax | 3 elements | 1,256.3 | 110.2 | 11.40× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,216.7 | 192.2 | 11.53× faster |
| sum | 3 elements | 1,291.5 | 111.9 | 11.54× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,684.5 | 2,292.0 | 11.64× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,677.9 | 573.3 | 11.65× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,715.5 | 2,462.0 | 11.66× faster |
| amin | 3 elements | 1,291.7 | 110.1 | 11.73× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,024.7 | 257.5 | 11.75× faster |
| tile | 3 elements | 2,318.1 | 192.4 | 12.05× faster |
| nansum | 3 elements, finite/NaN | 3,603.2 | 297.6 | 12.11× faster |
| roll | 1,024 elements | 6,235.5 | 511.6 | 12.19× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,249.3 | 1,329.4 | 12.22× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,851.5 | 1,044.5 | 12.30× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,800.5 | 1,036.0 | 12.36× faster |
| mean | 3 elements | 2,254.1 | 181.9 | 12.39× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,134.0 | 1,050.5 | 12.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,769.5 | 991.5 | 12.88× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,757.1 | 21,041.0 | 12.96× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,111.9 | 5,689.9 | 13.03× faster |
| linalg.norm | 3 elements | 1,064.8 | 81.6 | 13.05× faster |
| 3D vector length (norm) | pre-existing rows | 1,062.4 | 80.1 | 13.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,807.0 | 1,040.0 | 13.28× faster |
| unique: axis=0, return counts | 512 × 2 | 195,428.0 | 14,719.0 | 13.28× faster |
| 2D vector length (norm) | pre-existing rows | 1,068.1 | 79.9 | 13.37× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,888.0 | 1,031.0 | 13.47× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,905.7 | 212.4 | 13.68× faster |
| 3D vector distance | pre-existing rows | 1,546.1 | 111.8 | 13.83× faster |
| 2D vector distance | pre-existing rows | 1,544.6 | 110.6 | 13.97× faster |
| all | 3 elements | 1,742.6 | 124.6 | 13.99× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,735.0 | 979.0 | 14.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,847.5 | 985.0 | 14.06× faster |
| argwhere | 3 elements | 2,048.2 | 145.3 | 14.10× faster |
| distance | 3 elements | 1,586.7 | 112.5 | 14.10× faster |
| unique: axis=0, return index | 512 × 2 | 204,845.0 | 14,497.1 | 14.13× faster |
| 3D vector squared distance | pre-existing rows | 1,018.7 | 71.7 | 14.21× faster |
| random.seed | seed value | 1,379.0 | 96.9 | 14.23× faster |
| 2D vector squared distance | pre-existing rows | 998.3 | 70.1 | 14.24× faster |
| squared distance | 3 elements | 1,041.4 | 72.3 | 14.40× faster |
| unravel index | 1,024 elements | 15,406.0 | 1,053.2 | 14.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,191.5 | 353.0 | 14.71× faster |
| random.randint | 3 elements | 4,150.0 | 273.5 | 15.17× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,625.2 | 15,027.9 | 15.21× faster |
| roll | 3 elements | 5,581.4 | 366.5 | 15.23× faster |
| Output reuse: mean | 8 × 3, float64 | 4,137.5 | 270.5 | 15.30× faster |
| normalize | 3 elements | 1,783.0 | 115.8 | 15.40× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,635.9 | 168.6 | 15.63× faster |
| linspace | 3 elements | 3,905.2 | 249.5 | 15.65× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,775.0 | 300.0 | 15.92× faster |
| 3D vector normalization | pre-existing rows | 1,865.9 | 117.0 | 15.95× faster |
| 2D vector normalization | pre-existing rows | 1,882.5 | 116.6 | 16.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,372.5 | 749.5 | 16.51× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,185.5 | 734.5 | 16.59× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,205.5 | 717.0 | 17.02× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,290.0 | 191.4 | 17.19× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,105.9 | 3,579.3 | 17.35× faster |
| Output reuse: var | 8 × 3, float64 | 9,828.8 | 565.2 | 17.39× faster |
| nanmax | 3 elements, finite/NaN | 2,435.0 | 139.7 | 17.43× faster |
| Output reuse: std | 8 × 3, float64 | 10,587.9 | 604.5 | 17.52× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,347.0 | 3,553.1 | 17.55× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,143.5 | 745.5 | 17.63× faster |
| nanmin | 3 elements, finite/NaN | 2,418.1 | 136.4 | 17.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,050.5 | 734.5 | 17.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,306.5 | 691.0 | 17.81× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,145.1 | 3,473.6 | 17.89× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,647.6 | 816.6 | 17.94× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,508.6 | 3,484.6 | 17.94× faster |
| unique: return counts | 8 elements | 9,034.8 | 493.9 | 18.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,050.5 | 702.5 | 18.58× faster |
| Arguments: unique equal nan | 8 elements | 8,566.9 | 457.0 | 18.75× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,007.3 | 260.8 | 19.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,172.0 | 686.0 | 19.20× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,207.6 | 2,882.1 | 20.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,693.0 | 565.5 | 20.68× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,175.5 | 480.1 | 21.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,086.0 | 516.5 | 21.46× faster |
| Array protocol: contains | 3 int64 elements | 1,467.7 | 68.2 | 21.52× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,994.3 | 803.9 | 22.38× faster |
| Arguments: var correction | 8 × 3, float64 | 10,136.8 | 448.2 | 22.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,674.0 | 510.5 | 22.87× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,801.1 | 470.9 | 22.94× faster |
| Arguments: unique options | 8 elements | 17,747.8 | 768.9 | 23.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,069.5 | 479.0 | 23.11× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,933.9 | 423.5 | 23.46× faster |
| Arguments: std correction | 8 × 3, float64 | 10,543.6 | 440.0 | 23.96× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,537.2 | 431.4 | 24.43× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,763.5 | 504.5 | 25.30× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,596.5 | 487.0 | 25.87× faster |
| isclose | 3 elements | 13,216.3 | 505.8 | 26.13× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,110.5 | 525.0 | 26.88× faster |
| unique | 3 elements | 7,164.0 | 265.9 | 26.94× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,964.5 | 502.0 | 27.82× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,001.0 | 2,011.2 | 28.84× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,402.6 | 2,015.0 | 28.98× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,692.0 | 1,980.9 | 30.13× faster |
| std | 3 elements | 9,373.4 | 288.8 | 32.46× faster |
| allclose | 3 elements | 14,972.8 | 349.6 | 42.83× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,636.3 | 906.6 | 45.93× faster |
| unique: axis=0, return index | 8 × 2 | 32,596.3 | 647.4 | 50.35× faster |
| unique: axis=0, return counts | 8 × 2 | 39,354.0 | 682.8 | 57.64× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,215.1 | 877.9 | 58.34× faster |
| 3D vector cross product | pre-existing rows | 14,526.2 | 122.7 | 118.39× faster |
| cross | 3 elements | 14,848.2 | 122.7 | 121.01× faster |
| Array protocol: repr | 3 int64 elements | 19,158.4 | 104.1 | 184.04× faster |
| coplanar | 4 points | 20,275.1 | 66.4 | 305.35× faster |
| coplanar | 1,024 points | 1,215,906.6 | 2,323.5 | 523.31× faster |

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

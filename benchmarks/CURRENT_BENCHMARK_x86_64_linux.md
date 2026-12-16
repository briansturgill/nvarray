# nvarray full benchmark (x86_64, linux)

**2026-12-16 02:43 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1973/1997**
Median nvarray vs NumPy: **2.85× faster** · Average nvarray vs NumPy: **4.81× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: take clip **NumPy wins** | 8 × 3, float64 | 1,044.0 | 1,711.2 | 1.64× slower |
| Arguments: ascontiguousarray dtype **NumPy wins** | 8 × 3, float64 | 493.8 | 767.3 | 1.55× slower |
| Arguments: take wrap **NumPy wins** | 8 × 3, float64 | 1,050.2 | 1,614.2 | 1.54× slower |
| Arguments: asarray dtype **NumPy wins** | 8 × 3, float64 | 527.1 | 663.5 | 1.26× slower |
| Arguments: bincount weights **NumPy wins** | 8 elements | 541.8 | 674.8 | 1.25× slower |
| minimum **NumPy wins** | 1,024 elements | 667.5 | 721.9 | 1.08× slower |
| Arguments: concatenate axis **NumPy wins** | 8 × 3, float64 | 810.3 | 870.2 | 1.07× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,601.0 | 20,936.5 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 82.4 | 87.9 | 1.07× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,788.5 | 20,932.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.9 | 87.4 | 1.05× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 596.9 | 629.2 | 1.05× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,893.0 | 18,860.5 | 1.05× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 597.2 | 629.2 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.6 | 87.0 | 1.05× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,967.5 | 18,751.0 | 1.04× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,692.5 | 18,422.5 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 82.5 | 85.5 | 1.04× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,413.5 | 8,678.0 | 1.03× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,135.0 | 4,184.2 | 1.01× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,708.0 | 8,808.5 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,229.5 | 18,414.0 | 1.01× slower |
| integer operator.absolute **NumPy wins** | 1,024 elements, int64 | 616.7 | 622.7 | 1.01× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,266.0 | 18,380.5 | 1.01× slower |
| divmod | 1,024 elements | 10,186.4 | 10,114.1 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 47.5 | 47.0 | 1.01× faster |
| unique | 1,024 elements | 10,031.9 | 9,908.0 | 1.01× faster |
| Output reuse: arctan | 8 × 3, float64 | 534.7 | 524.1 | 1.02× faster |
| normalize | 1,024 elements | 2,583.0 | 2,527.4 | 1.02× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,006.8 | 17,610.8 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 25,094.1 | 24,352.2 | 1.03× faster |
| integer remainder | 1,024 elements, int64 | 8,397.3 | 8,124.9 | 1.03× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,411.5 | 8,107.9 | 1.04× faster |
| integer mod | 1,024 elements, int64 | 8,454.9 | 8,115.3 | 1.04× faster |
| power | 1,024 elements | 17,043.5 | 16,333.5 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,396.7 | 59,556.1 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 69,875.7 | 66,656.7 | 1.05× faster |
| linalg.norm | 1,024 elements | 1,220.5 | 1,162.2 | 1.05× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.5 | 129.3 | 1.06× faster |
| Array protocol: len | 3 int64 elements | 49.5 | 46.8 | 1.06× faster |
| multiply | 1,024 elements | 686.9 | 648.7 | 1.06× faster |
| pow | 1,024 elements | 17,393.3 | 16,327.9 | 1.07× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 855.0 | 801.5 | 1.07× faster |
| Output reuse: trunc | 512 × 3, float64 | 753.8 | 705.9 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,831.1 | 12,897.5 | 1.07× faster |
| in-place mod | 1,024 elements | 9,022.0 | 8,394.5 | 1.07× faster |
| trunc | 1,024 elements | 653.2 | 607.5 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 218.9 | 202.9 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 141.4 | 131.0 | 1.08× faster |
| Arguments: astype dtype | 8 × 3, float64 | 349.6 | 323.5 | 1.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,606.5 | 19,982.5 | 1.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,266.5 | 26,102.5 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,700.1 | 2,483.8 | 1.09× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 847.0 | 771.5 | 1.10× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.5 | 508.8 | 1.10× faster |
| mod | 1,024 elements | 8,039.7 | 7,279.6 | 1.10× faster |
| Output reuse: square | 512 × 3, float64 | 755.1 | 683.2 | 1.11× faster |
| remainder | 1,024 elements | 8,044.2 | 7,277.0 | 1.11× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,898.5 | 3,503.0 | 1.11× faster |
| pow | 3 elements | 413.4 | 370.9 | 1.11× faster |
| Array method: tolist | 3 elements | 125.0 | 112.0 | 1.12× faster |
| power | 3 elements | 415.9 | 371.0 | 1.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,689.5 | 1,498.0 | 1.13× faster |
| trunc | 3 elements | 379.6 | 334.8 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 138.6 | 121.6 | 1.14× faster |
| floor divide | 1,024 elements | 9,004.2 | 7,898.5 | 1.14× faster |
| around.decimals | 1,024 elements | 3,542.2 | 3,102.5 | 1.14× faster |
| square | 1,024 elements | 636.0 | 555.9 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.7 | 119.4 | 1.14× faster |
| Array method: transpose | 1,024 elements | 239.8 | 208.7 | 1.15× faster |
| maximum | 1,024 elements | 665.0 | 578.7 | 1.15× faster |
| logical and | 1,024 elements | 1,604.0 | 1,395.8 | 1.15× faster |
| Array method: transpose | 3 elements | 240.0 | 208.4 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.5 | 124.6 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 289.1 | 250.1 | 1.16× faster |
| fmax | 1,024 elements | 740.5 | 640.5 | 1.16× faster |
| remainder | 3 elements | 389.2 | 335.9 | 1.16× faster |
| fmin.different | 1,024 elements | 687.0 | 592.5 | 1.16× faster |
| mod | 3 elements | 389.2 | 335.6 | 1.16× faster |
| round.decimals | 1,024 elements | 3,583.3 | 3,077.9 | 1.16× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,244.5 | 1,915.8 | 1.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,173.5 | 3,529.5 | 1.18× faster |
| Output reuse: signbit | 512 × 3, float64 | 608.2 | 510.3 | 1.19× faster |
| fmin | 1,024 elements | 752.5 | 631.0 | 1.19× faster |
| add | 1,024 elements | 632.4 | 529.2 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,616.0 | 7,193.0 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 179.3 | 148.7 | 1.21× faster |
| Array method: tobytes | 3 elements | 106.8 | 88.4 | 1.21× faster |
| isnan | 1,024 elements | 566.7 | 467.0 | 1.21× faster |
| logical xor | 1,024 elements | 1,592.0 | 1,306.0 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,874.0 | 7,269.0 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,825.0 | 3,130.5 | 1.22× faster |
| square | 3 elements | 370.2 | 300.0 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,885.5 | 3,142.0 | 1.24× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,085.6 | 2,485.6 | 1.24× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,278.0 | 1,830.5 | 1.24× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,533.7 | 2,031.3 | 1.25× faster |
| floor divide | 3 elements | 390.6 | 312.0 | 1.25× faster |
| Array method: astype | 1,024 elements | 812.1 | 647.0 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,317.0 | 16,939.5 | 1.26× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,993.5 | 3,170.0 | 1.26× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 801.1 | 632.8 | 1.27× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.2 | 126.1 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,559.2 | 9,872.8 | 1.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,387.0 | 16,799.5 | 1.27× faster |
| logical not | 1,024 elements | 1,076.4 | 844.4 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,452.6 | 45,631.0 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,440.7 | 51,082.5 | 1.28× faster |
| Output reuse: degrees | 8 × 3, float64 | 428.4 | 333.9 | 1.28× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,326.5 | 2,587.0 | 1.29× faster |
| count nonzero | 1,024 elements | 786.0 | 611.2 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,565.4 | 9,756.8 | 1.29× faster |
| integer maximum | 1,024 elements, int64 | 685.2 | 531.4 | 1.29× faster |
| Output reuse: ceil | 512 × 3, float64 | 748.2 | 578.2 | 1.29× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,804.0 | 3,710.5 | 1.29× faster |
| Output reuse: floor | 512 × 3, float64 | 750.2 | 579.3 | 1.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,689.5 | 2,838.5 | 1.30× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 899.0 | 691.0 | 1.30× faster |
| Output reuse: rint | 512 × 3, float64 | 753.8 | 579.2 | 1.30× faster |
| integer minimum | 1,024 elements, int64 | 704.3 | 539.1 | 1.31× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,623.0 | 16,543.5 | 1.31× faster |
| true divide | 1,024 elements | 939.6 | 715.9 | 1.31× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,736.0 | 2,845.5 | 1.31× faster |
| divide | 1,024 elements | 940.0 | 715.6 | 1.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,168.5 | 3,162.5 | 1.32× faster |
| Output reuse: round | 512 × 3, float64 | 1,372.7 | 1,041.0 | 1.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,818.5 | 16,522.5 | 1.32× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,734.0 | 2,822.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,475.5 | 6,401.5 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,731.0 | 6,583.5 | 1.33× faster |
| sqrt | 1,024 elements | 1,144.1 | 860.7 | 1.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,708.0 | 2,781.5 | 1.33× faster |
| Array method: reshape | 1,024 elements | 207.6 | 155.7 | 1.33× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,544.2 | 1,157.2 | 1.33× faster |
| sign | 1,024 elements | 1,190.9 | 892.4 | 1.33× faster |
| signbit | 1,024 elements | 539.5 | 404.2 | 1.33× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,435.2 | 1,070.5 | 1.34× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,576.0 | 2,648.0 | 1.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,551.5 | 2,622.0 | 1.35× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,009.5 | 745.0 | 1.36× faster |
| Output reuse: trunc | 8 × 3, float64 | 407.2 | 299.8 | 1.36× faster |
| Output reuse: square | 8 × 3, float64 | 414.7 | 305.3 | 1.36× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.6 | 116.0 | 1.36× faster |
| frombuffer.writable | 3 elements | 243.8 | 179.0 | 1.36× faster |
| Arguments: bincount weights | 512 elements | 1,172.1 | 859.4 | 1.36× faster |
| Array method: all | 1,024 elements | 1,267.3 | 927.2 | 1.37× faster |
| Output reuse: divide | 512 × 3, float64 | 1,459.0 | 1,062.3 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 936.5 | 681.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 946.0 | 687.5 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,612.5 | 1,164.0 | 1.39× faster |
| integer multiply | 1,024 elements, int64 | 761.9 | 549.7 | 1.39× faster |
| ceil | 1,024 elements | 593.7 | 423.5 | 1.40× faster |
| isfinite | 1,024 elements | 606.2 | 431.0 | 1.41× faster |
| integer negative | 1,024 elements, int64 | 544.3 | 386.8 | 1.41× faster |
| Arguments: transpose axes | 8 × 3, float64 | 477.1 | 338.7 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,086.5 | 769.5 | 1.41× faster |
| squeeze | 1 × 3 | 282.6 | 200.1 | 1.41× faster |
| hypot | 1,024 elements | 9,087.4 | 6,426.2 | 1.41× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,971.5 | 3,505.0 | 1.42× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,977.5 | 3,495.0 | 1.42× faster |
| integer operator.negative | 1,024 elements, int64 | 543.3 | 381.3 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,503.0 | 3,157.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,228.0 | 859.0 | 1.43× faster |
| floor | 1,024 elements | 606.8 | 423.1 | 1.43× faster |
| Array method: ravel | 3 elements | 140.1 | 97.6 | 1.44× faster |
| Output reuse: cos | 8 × 3, float64 | 550.9 | 382.9 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,509.0 | 3,125.0 | 1.44× faster |
| Output reuse: add | 512 × 3, float64 | 1,002.4 | 693.9 | 1.44× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,248.0 | 14,668.0 | 1.45× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,749.2 | 2,582.6 | 1.45× faster |
| less | 1,024 elements | 538.3 | 370.2 | 1.45× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,070.9 | 735.7 | 1.46× faster |
| Array method: ravel | 1,024 elements | 143.2 | 98.3 | 1.46× faster |
| rint | 1,024 elements | 661.8 | 454.2 | 1.46× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,331.0 | 14,582.0 | 1.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,724.5 | 3,883.5 | 1.47× faster |
| float64 | scalar 1,024 | 134.0 | 90.8 | 1.48× faster |
| atleast 1d | 1,024 elements | 243.8 | 165.2 | 1.48× faster |
| float64 | scalar 3 | 134.0 | 90.7 | 1.48× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,197.9 | 810.2 | 1.48× faster |
| Array method: prod | 1,024 elements | 1,773.9 | 1,199.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,756.5 | 3,213.5 | 1.48× faster |
| atleast 1d | 3 elements | 244.1 | 164.8 | 1.48× faster |
| sqrt out | 512 elements | 776.4 | 523.7 | 1.48× faster |
| where(condition): 1d | 8 elements | 371.1 | 248.8 | 1.49× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,185.0 | 6,157.5 | 1.49× faster |
| Output reuse: floor divide | 8 × 3, float64 | 856.8 | 574.3 | 1.49× faster |
| Output reuse: tan | 8 × 3, float64 | 573.3 | 383.6 | 1.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,710.0 | 11,826.0 | 1.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,567.0 | 14,393.5 | 1.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,437.5 | 6,297.5 | 1.50× faster |
| bitwise xor | 1,024 elements | 645.8 | 430.9 | 1.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,540.5 | 11,693.5 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,401.0 | 931.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,652.5 | 3,091.5 | 1.50× faster |
| Array method: reshape | 3 elements | 208.2 | 138.3 | 1.51× faster |
| Output reuse: arccos | 8 × 3, float64 | 586.3 | 389.0 | 1.51× faster |
| greater equal | 1,024 elements | 563.3 | 372.3 | 1.51× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,546.0 | 14,227.0 | 1.51× faster |
| frombuffer.writable | 1,024 elements | 264.5 | 174.6 | 1.51× faster |
| Output reuse: invert | 512 × 3, int64 | 657.3 | 433.8 | 1.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,910.5 | 2,580.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,669.0 | 3,078.0 | 1.52× faster |
| integer true divide | 1,024 elements, int64 | 2,354.8 | 1,550.1 | 1.52× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,578.0 | 1,038.0 | 1.52× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,825.0 | 17,627.5 | 1.52× faster |
| integer divide | 1,024 elements, int64 | 2,359.0 | 1,550.1 | 1.52× faster |
| frombuffer | 1,024 elements | 249.7 | 164.0 | 1.52× faster |
| frombuffer | 3 elements | 250.1 | 164.1 | 1.52× faster |
| iterable | 3 elements | 126.6 | 83.0 | 1.53× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,235.5 | 809.5 | 1.53× faster |
| bitwise and | 1,024 elements | 682.6 | 445.8 | 1.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,832.5 | 12,258.5 | 1.54× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,778.0 | 17,336.8 | 1.54× faster |
| iterable | 1,024 elements | 127.3 | 82.3 | 1.55× faster |
| integer operator.multiply | 1,024 elements, int64 | 840.9 | 543.3 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,076.5 | 2,628.5 | 1.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,226.5 | 12,379.0 | 1.55× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,213.0 | 1,424.5 | 1.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,470.0 | 12,503.0 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,069.5 | 11,596.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,919.5 | 3,154.0 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,821.0 | 1,166.0 | 1.56× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,402.2 | 1,537.7 | 1.56× faster |
| Output reuse: power | 8 × 3, float64 | 1,080.9 | 690.1 | 1.57× faster |
| greater | 1,024 elements | 538.1 | 343.3 | 1.57× faster |
| concatenate | 3 elements | 579.5 | 369.7 | 1.57× faster |
| less equal | 1,024 elements | 537.9 | 343.0 | 1.57× faster |
| abs | 1,024 elements | 598.3 | 381.0 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,800.5 | 11,324.5 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,905.5 | 12,004.0 | 1.57× faster |
| absolute | 1,024 elements | 601.0 | 381.4 | 1.58× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,685.6 | 17,553.1 | 1.58× faster |
| concatenate | 1,024 elements | 1,053.6 | 664.7 | 1.59× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 827.3 | 521.2 | 1.59× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,332.4 | 2,097.8 | 1.59× faster |
| flip | 3 elements | 409.6 | 257.7 | 1.59× faster |
| subtract | 1,024 elements | 759.7 | 476.3 | 1.60× faster |
| Output reuse: isnan | 512 × 3, float64 | 633.5 | 396.9 | 1.60× faster |
| Output reuse: remainder | 8 × 3, float64 | 837.0 | 523.9 | 1.60× faster |
| flip | 1,024 elements | 411.9 | 257.8 | 1.60× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 975.5 | 607.0 | 1.61× faster |
| zeros | 3 elements | 169.0 | 104.9 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,646.5 | 2,873.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,208.5 | 2,602.0 | 1.62× faster |
| empty | 1,024 elements | 198.0 | 121.5 | 1.63× faster |
| nvarray | 3 elements | 169.2 | 103.8 | 1.63× faster |
| empty | 3 elements | 167.0 | 102.4 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,293.5 | 13,056.0 | 1.63× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,664.7 | 1,018.8 | 1.63× faster |
| Arguments: transpose axes | 512 × 3, float64 | 485.6 | 296.6 | 1.64× faster |
| integer operator.subtract | 1,024 elements, int64 | 724.7 | 442.1 | 1.64× faster |
| log | 1,024 elements | 6,069.7 | 3,695.5 | 1.64× faster |
| Output reuse: hypot | 512 × 3, float64 | 16,107.5 | 9,795.5 | 1.64× faster |
| Arguments: searchsorted right | 8 elements | 928.6 | 562.9 | 1.65× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,195.5 | 724.5 | 1.65× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,745.0 | 4,084.0 | 1.65× faster |
| Output reuse: logical not | 8 × 3, float64 | 425.4 | 257.3 | 1.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,665.5 | 2,821.5 | 1.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,793.5 | 4,107.5 | 1.65× faster |
| Output reuse: sinh | 8 × 3, float64 | 842.0 | 508.7 | 1.66× faster |
| in-place power | 1,024 elements | 770.5 | 464.5 | 1.66× faster |
| integer operator.add | 1,024 elements, int64 | 738.7 | 443.1 | 1.67× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 933.5 | 559.5 | 1.67× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,130.3 | 677.3 | 1.67× faster |
| var | 1,024 elements | 10,199.8 | 6,105.8 | 1.67× faster |
| Output reuse: log | 512 × 3, float64 | 8,837.9 | 5,285.5 | 1.67× faster |
| Arguments: empty like shape | 8 × 3, float64 | 404.9 | 242.0 | 1.67× faster |
| ndim | 3 elements | 179.9 | 107.5 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,889.0 | 13,048.5 | 1.68× faster |
| logical or | 1,024 elements | 1,593.6 | 949.7 | 1.68× faster |
| ndim | 1,024 elements | 179.8 | 106.8 | 1.68× faster |
| Arguments: interp period | 512 elements | 16,448.8 | 9,768.2 | 1.68× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,240.5 | 734.5 | 1.69× faster |
| Output reuse: exp | 8 × 3, float64 | 533.8 | 315.2 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,144.0 | 10,095.5 | 1.70× faster |
| not equal | 1,024 elements | 533.2 | 313.5 | 1.70× faster |
| diagonal | 1 × 3 | 603.6 | 354.4 | 1.70× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 976.4 | 572.8 | 1.70× faster |
| Output reuse: log2 | 8 × 3, float64 | 633.4 | 371.0 | 1.71× faster |
| random.rand | 1,024 elements | 6,211.6 | 3,633.2 | 1.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,356.0 | 4,872.0 | 1.72× faster |
| equal | 1,024 elements | 538.1 | 313.2 | 1.72× faster |
| Output reuse: sin | 8 × 3, float64 | 639.4 | 372.1 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,654.0 | 5,021.5 | 1.72× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,004.8 | 582.8 | 1.72× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,015.0 | 588.2 | 1.73× faster |
| zeros | 1,024 elements | 320.9 | 185.9 | 1.73× faster |
| diagonal | 32 × 32 | 610.2 | 353.4 | 1.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,258.0 | 14,006.5 | 1.73× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,001.5 | 578.0 | 1.73× faster |
| Array protocol: unpickle | 3 int64 elements | 2,788.3 | 1,608.2 | 1.73× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,185.0 | 1,259.4 | 1.73× faster |
| in-place floor divide | 1,024 elements | 1,994.5 | 1,149.0 | 1.74× faster |
| bitwise or | 1,024 elements | 628.8 | 362.0 | 1.74× faster |
| exp | 1,024 elements | 6,025.1 | 3,467.2 | 1.74× faster |
| Array method: min | 1,024 elements | 717.1 | 412.6 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,608.0 | 4,941.5 | 1.74× faster |
| nvarray | 1,024 elements | 292.2 | 167.7 | 1.74× faster |
| copysign | 3 elements | 398.0 | 228.0 | 1.75× faster |
| isinf | 1,024 elements | 590.9 | 338.1 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,026.5 | 2,868.0 | 1.75× faster |
| Output reuse: exp | 512 × 3, float64 | 8,658.4 | 4,938.8 | 1.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,097.0 | 2,902.0 | 1.76× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,575.0 | 895.0 | 1.76× faster |
| Output reuse: log | 8 × 3, float64 | 575.4 | 326.3 | 1.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,374.5 | 4,747.5 | 1.76× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,146.2 | 649.2 | 1.77× faster |
| negative | 1,024 elements | 531.4 | 300.7 | 1.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,649.5 | 3,193.0 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,231.5 | 1,824.5 | 1.77× faster |
| empty like | 3 elements | 280.8 | 158.3 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,118.0 | 2,321.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,589.0 | 3,713.5 | 1.77× faster |
| fromiter | 3 elements | 530.8 | 299.1 | 1.77× faster |
| sinh | 3 elements | 397.7 | 223.9 | 1.78× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,281.0 | 721.0 | 1.78× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,934.5 | 9,514.5 | 1.78× faster |
| integer add | 1,024 elements, int64 | 667.1 | 374.5 | 1.78× faster |
| Output reuse: clip | 512 × 3, float64 | 2,558.8 | 1,436.3 | 1.78× faster |
| Output reuse: isinf | 512 × 3, float64 | 665.7 | 373.2 | 1.78× faster |
| arcsinh | 3 elements | 405.0 | 227.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,602.5 | 898.0 | 1.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,603.5 | 12,656.0 | 1.79× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,492.5 | 835.5 | 1.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,137.5 | 14,059.5 | 1.79× faster |
| array | 3 elements | 338.1 | 189.1 | 1.79× faster |
| bitwise invert | 1,024 elements | 542.9 | 302.7 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,808.5 | 2,123.0 | 1.79× faster |
| size | 1,024 elements | 220.6 | 122.9 | 1.79× faster |
| Array method: max | 1,024 elements | 716.3 | 398.8 | 1.80× faster |
| add | 3 elements | 369.8 | 205.8 | 1.80× faster |
| bitwise not | 1,024 elements | 542.9 | 302.1 | 1.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,214.5 | 2,901.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,564.5 | 3,094.5 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,992.5 | 2,775.5 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,413.0 | 784.5 | 1.80× faster |
| atleast 2d | 3 elements | 464.8 | 257.5 | 1.81× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 448.1 | 248.2 | 1.81× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,905.4 | 1,054.3 | 1.81× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,311.5 | 725.5 | 1.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,687.5 | 12,549.5 | 1.81× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,444.8 | 797.9 | 1.81× faster |
| log10 | 3 elements | 384.7 | 212.4 | 1.81× faster |
| Arguments: tobytes order | 512 × 3, float64 | 962.4 | 531.2 | 1.81× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,017.5 | 560.5 | 1.82× faster |
| subtract | 3 elements | 367.9 | 202.6 | 1.82× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 707.5 | 389.5 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,050.0 | 14,338.0 | 1.82× faster |
| multiply | 3 elements | 368.8 | 202.9 | 1.82× faster |
| fabs | 3 elements | 360.1 | 198.1 | 1.82× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,439.1 | 791.1 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,483.0 | 3,563.5 | 1.82× faster |
| atleast 2d | 1,024 elements | 469.6 | 258.1 | 1.82× faster |
| var | 3 elements | 8,728.8 | 4,797.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,644.0 | 903.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,897.5 | 2,687.5 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,134.5 | 2,265.0 | 1.83× faster |
| Output reuse: isfinite | 512 × 3, float64 | 685.8 | 374.8 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,188.0 | 1,195.5 | 1.83× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 376.5 | 205.4 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,657.0 | 903.0 | 1.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,769.0 | 12,942.0 | 1.84× faster |
| integer greater | 1,024 elements, int64 | 650.0 | 353.8 | 1.84× faster |
| integer subtract | 1,024 elements, int64 | 682.5 | 371.4 | 1.84× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,035.5 | 2,740.0 | 1.84× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,127.5 | 14,215.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,278.0 | 1,781.0 | 1.84× faster |
| fmax | 3 elements | 429.4 | 233.1 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,612.0 | 3,038.5 | 1.85× faster |
| log2 | 3 elements | 378.2 | 204.7 | 1.85× faster |
| fmin | 3 elements | 429.2 | 232.3 | 1.85× faster |
| integer operator.invert | 1,024 elements, int64 | 561.7 | 303.9 | 1.85× faster |
| indices | 32 × 32 | 3,415.4 | 1,847.3 | 1.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,692.0 | 12,805.5 | 1.85× faster |
| Output reuse: log1p | 8 × 3, float64 | 578.6 | 312.6 | 1.85× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 407.5 | 220.0 | 1.85× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,334.0 | 720.0 | 1.85× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 429.0 | 231.5 | 1.85× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,485.0 | 801.0 | 1.85× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,782.0 | 2,039.5 | 1.85× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,206.0 | 1,188.0 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,396.5 | 9,362.0 | 1.86× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,522.5 | 818.0 | 1.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,759.5 | 2,019.5 | 1.86× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 432.0 | 232.0 | 1.86× faster |
| bincount | 3 elements | 366.2 | 196.5 | 1.86× faster |
| size | 3 elements | 229.2 | 122.9 | 1.86× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,076.5 | 577.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,801.5 | 2,573.5 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,926.5 | 3,174.0 | 1.87× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,179.5 | 2,773.0 | 1.87× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,171.7 | 627.2 | 1.87× faster |
| log | 3 elements | 377.0 | 201.8 | 1.87× faster |
| expm1 | 3 elements | 377.4 | 202.0 | 1.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,504.0 | 805.0 | 1.87× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,831.0 | 2,050.0 | 1.87× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 405.0 | 216.5 | 1.87× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,362.9 | 6,602.4 | 1.87× faster |
| log1p | 3 elements | 381.9 | 203.9 | 1.87× faster |
| Array method: copy | 3 elements | 242.6 | 129.4 | 1.87× faster |
| Output reuse: sqrt | 512 × 3, float64 | 2,523.8 | 1,345.9 | 1.88× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 455.4 | 242.8 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,870.5 | 2,592.5 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,783.5 | 2,013.5 | 1.88× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,081.0 | 2,698.5 | 1.88× faster |
| Array method: flatten | 3 elements | 249.0 | 132.2 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,525.0 | 808.5 | 1.89× faster |
| invert | 1,024 elements | 569.1 | 301.7 | 1.89× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 682.1 | 361.4 | 1.89× faster |
| arctan | 3 elements | 376.3 | 199.2 | 1.89× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,906.0 | 2,594.5 | 1.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,216.0 | 643.0 | 1.89× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 419.0 | 221.5 | 1.89× faster |
| Arguments: stack axis | 512 × 3, float64 | 7,026.6 | 3,714.1 | 1.89× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,016.5 | 537.0 | 1.89× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 673.7 | 355.6 | 1.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,947.5 | 2,602.5 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,557.5 | 818.5 | 1.90× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,789.0 | 1,459.5 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,414.5 | 2,306.5 | 1.91× faster |
| Output reuse: expm1 | 8 × 3, float64 | 561.0 | 293.1 | 1.91× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,578.7 | 6,030.6 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,316.5 | 4,843.0 | 1.92× faster |
| column stack | 1,024 elements | 2,775.1 | 1,442.3 | 1.92× faster |
| arcsin | 3 elements | 376.0 | 195.3 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,802.5 | 1,974.0 | 1.93× faster |
| Arguments: fromiter count | 8 Python integers | 718.8 | 372.8 | 1.93× faster |
| logical xor | 3 elements | 370.0 | 191.8 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,834.5 | 1,983.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,849.5 | 2,505.0 | 1.94× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 636.5 | 328.5 | 1.94× faster |
| arctan2 | 3 elements | 402.3 | 207.6 | 1.94× faster |
| integer equal | 1,024 elements, int64 | 578.4 | 298.3 | 1.94× faster |
| integer less equal | 1,024 elements, int64 | 651.8 | 335.7 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,964.5 | 2,554.5 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,637.5 | 2,891.0 | 1.95× faster |
| exp | 3 elements | 375.3 | 192.4 | 1.95× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,306.5 | 2,207.5 | 1.95× faster |
| rint | 3 elements | 359.5 | 183.7 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,055.5 | 1,561.0 | 1.96× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,474.0 | 753.0 | 1.96× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,475.0 | 753.0 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,094.0 | 2,598.5 | 1.96× faster |
| integer operator.greater equal | 1,024 elements, int64 | 682.6 | 348.0 | 1.96× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,475.5 | 751.5 | 1.96× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 430.0 | 219.0 | 1.96× faster |
| integer less | 1,024 elements, int64 | 649.1 | 330.4 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,375.0 | 1,717.0 | 1.97× faster |
| operator.xor | 1,024 elements | 701.6 | 356.8 | 1.97× faster |
| rad2deg | 3 elements | 327.7 | 166.4 | 1.97× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,930.0 | 978.0 | 1.97× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,099.0 | 556.5 | 1.97× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,087.0 | 2,067.0 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,670.5 | 2,359.5 | 1.98× faster |
| degrees | 3 elements | 328.7 | 166.0 | 1.98× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,787.9 | 2,416.5 | 1.98× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,930.5 | 1,478.5 | 1.98× faster |
| empty like | 1,024 elements | 312.2 | 157.5 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,446.6 | 729.0 | 1.98× faster |
| integer greater equal | 1,024 elements, int64 | 654.4 | 329.4 | 1.99× faster |
| logical or | 3 elements | 377.1 | 189.8 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,420.5 | 11,276.5 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 292.1 | 146.9 | 1.99× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,353.5 | 4,700.0 | 1.99× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,963.0 | 1,488.5 | 1.99× faster |
| fmin.different | 3 elements | 390.3 | 195.9 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 708.5 | 355.5 | 1.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,428.0 | 2,221.0 | 1.99× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,087.0 | 2,049.5 | 1.99× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,777.0 | 2,895.0 | 2.00× faster |
| radians | 3 elements | 327.7 | 164.2 | 2.00× faster |
| arange | 1,024 elements | 669.8 | 335.4 | 2.00× faster |
| sin out | 8 elements | 437.1 | 218.6 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,119.0 | 1,559.5 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,586.0 | 792.5 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 715.5 | 357.5 | 2.00× faster |
| deg2rad | 3 elements | 327.6 | 163.6 | 2.00× faster |
| Arguments: take clip | 512 × 3, float64 | 3,098.9 | 1,547.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,831.5 | 914.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,499.0 | 1,744.5 | 2.01× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,154.5 | 2,069.5 | 2.01× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 209.2 | 2.01× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,079.5 | 2,031.0 | 2.01× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,010.5 | 502.5 | 2.01× faster |
| Array method: flatten | 1,024 elements | 419.8 | 208.4 | 2.01× faster |
| squared distance | 1,024 elements | 1,458.7 | 723.6 | 2.02× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,874.0 | 3,402.5 | 2.02× faster |
| interp.periodic | 1,024 elements | 38,340.4 | 18,935.1 | 2.02× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,071.5 | 1,514.5 | 2.03× faster |
| cumprod | 1,024 elements | 5,149.0 | 2,537.9 | 2.03× faster |
| 3D vector subtraction | pre-existing rows | 396.3 | 195.3 | 2.03× faster |
| integer divmod | 3 elements, int64 | 918.4 | 451.9 | 2.03× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,051.5 | 1,501.0 | 2.03× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,497.5 | 736.5 | 2.03× faster |
| 3D vector component-wise multiplication | pre-existing rows | 398.8 | 196.0 | 2.03× faster |
| Output reuse: divide | 8 × 3, float64 | 650.5 | 319.7 | 2.03× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,504.5 | 739.0 | 2.04× faster |
| 3D vector addition | pre-existing rows | 399.2 | 196.0 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,684.5 | 2,299.5 | 2.04× faster |
| where(condition): 2d | 8 × 2 | 660.1 | 324.0 | 2.04× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,504.0 | 738.0 | 2.04× faster |
| integer not equal | 1,024 elements, int64 | 606.1 | 297.2 | 2.04× faster |
| 2D vector subtraction | pre-existing rows | 395.5 | 193.9 | 2.04× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,220.0 | 597.5 | 2.04× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.7 | 195.2 | 2.04× faster |
| 2D vector addition | pre-existing rows | 398.2 | 194.9 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,646.0 | 804.5 | 2.05× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,516.0 | 740.0 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,854.0 | 1,391.0 | 2.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,440.0 | 1,676.0 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,157.5 | 1,538.0 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,839.0 | 11,117.5 | 2.05× faster |
| divide | 3 elements | 357.0 | 173.6 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,278.0 | 10,826.0 | 2.06× faster |
| true divide | 3 elements | 356.6 | 173.2 | 2.06× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,328.0 | 645.0 | 2.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,325.0 | 643.5 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,906.5 | 925.0 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,048.5 | 10,689.0 | 2.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,344.0 | 3,557.0 | 2.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,589.5 | 3,675.5 | 2.06× faster |
| signbit | 3 elements | 364.9 | 176.6 | 2.07× faster |
| Output reuse: add | 8 × 3, float64 | 660.0 | 319.1 | 2.07× faster |
| random.uniform | 1,024 elements | 7,771.2 | 3,747.3 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,043.0 | 2,431.0 | 2.07× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,024.5 | 2,419.8 | 2.08× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,331.1 | 1,121.2 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,056.5 | 507.5 | 2.08× faster |
| Output reuse: log10 | 8 × 3, float64 | 627.8 | 301.5 | 2.08× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,120.5 | 538.0 | 2.08× faster |
| integer add | 3 elements, int64 | 364.9 | 175.1 | 2.08× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 646.0 | 309.5 | 2.09× faster |
| integer operator.less | 1,024 elements, int64 | 681.1 | 325.8 | 2.09× faster |
| arange | 3 elements | 355.3 | 169.9 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,184.0 | 1,522.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,150.5 | 1,500.0 | 2.10× faster |
| Array method: astype | 3 elements | 308.3 | 146.6 | 2.10× faster |
| operator.divmod | 3 elements | 1,000.0 | 475.0 | 2.11× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,164.6 | 553.0 | 2.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,459.5 | 2,590.5 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,872.0 | 8,937.0 | 2.11× faster |
| integer multiply | 3 elements, int64 | 363.8 | 172.1 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,874.0 | 1,831.5 | 2.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,483.5 | 2,119.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,360.0 | 641.0 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,584.0 | 2,157.0 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,867.5 | 8,875.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,455.5 | 2,565.5 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,748.5 | 1,292.0 | 2.13× faster |
| Output reuse: subtract | 8 × 3, float64 | 654.5 | 307.2 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,631.0 | 1,703.5 | 2.13× faster |
| integer subtract | 3 elements, int64 | 369.7 | 173.2 | 2.13× faster |
| integer floor divide | 3 elements, int64 | 383.6 | 179.5 | 2.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,228.0 | 1,510.0 | 2.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,411.0 | 5,805.0 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,894.0 | 1,353.5 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,972.0 | 8,404.5 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,217.0 | 568.5 | 2.14× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,159.2 | 2,409.8 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,158.5 | 1,475.0 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,353.5 | 2,029.0 | 2.15× faster |
| copy | 3 elements | 426.7 | 198.6 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,402.0 | 8,557.0 | 2.15× faster |
| integer operator.greater | 1,024 elements, int64 | 700.5 | 325.1 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,686.5 | 2,174.5 | 2.16× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,093.0 | 507.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,581.0 | 2,124.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,385.5 | 2,032.0 | 2.16× faster |
| prod | 1,024 elements | 2,463.4 | 1,140.7 | 2.16× faster |
| hypot | 3 elements | 376.0 | 173.6 | 2.17× faster |
| Output reuse: multiply | 8 × 3, float64 | 665.9 | 307.4 | 2.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,945.5 | 1,359.0 | 2.17× faster |
| integer remainder | 3 elements, int64 | 390.6 | 180.1 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,284.0 | 1,513.0 | 2.17× faster |
| integer mod | 3 elements, int64 | 391.3 | 180.2 | 2.17× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,064.5 | 23,027.5 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,439.0 | 8,466.0 | 2.18× faster |
| Array method: copy | 1,024 elements | 441.5 | 202.7 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,108.0 | 2,344.5 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,722.5 | 2,166.5 | 2.18× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,338.0 | 1,531.0 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,666.5 | 2,596.0 | 2.18× faster |
| isinf | 3 elements | 377.2 | 172.7 | 2.18× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,462.5 | 2,043.0 | 2.18× faster |
| integer operator.less equal | 1,024 elements, int64 | 710.4 | 324.9 | 2.19× faster |
| isnan | 3 elements | 378.2 | 172.9 | 2.19× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,625.5 | 2,113.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,324.5 | 8,366.5 | 2.19× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,339.5 | 1,524.5 | 2.19× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,057.3 | 482.5 | 2.19× faster |
| arcsinh | 1,024 elements | 17,021.4 | 7,759.7 | 2.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,767.0 | 805.5 | 2.19× faster |
| take | 1,024 elements | 2,310.8 | 1,050.8 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 659.0 | 299.5 | 2.20× faster |
| right shift | 3 elements | 365.9 | 166.2 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,186.0 | 1,899.0 | 2.20× faster |
| searchsorted | 1,024 elements | 13,557.4 | 6,145.5 | 2.21× faster |
| ceil | 3 elements | 338.1 | 153.1 | 2.21× faster |
| isfinite | 3 elements | 382.5 | 173.0 | 2.21× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,210.5 | 546.5 | 2.22× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,431.9 | 2,451.4 | 2.22× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,369.5 | 618.0 | 2.22× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 2,134.4 | 961.9 | 2.22× faster |
| floor | 3 elements | 338.0 | 152.2 | 2.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,734.5 | 1,681.5 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,246.5 | 1,461.5 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,663.5 | 1,649.0 | 2.22× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,219.0 | 548.5 | 2.22× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,903.5 | 2,206.0 | 2.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,201.5 | 1,439.5 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,306.5 | 2,385.5 | 2.22× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,078.0 | 1,832.0 | 2.23× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,440.4 | 1,095.3 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,215.5 | 545.5 | 2.23× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,235.0 | 554.0 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,210.0 | 542.5 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,268.0 | 1,913.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,216.0 | 1,889.0 | 2.23× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,225.5 | 547.5 | 2.24× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.0 | 541.0 | 2.24× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,254.0 | 559.5 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,457.0 | 22,510.0 | 2.24× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,808.0 | 1,694.5 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,964.0 | 7,992.5 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,258.0 | 2,333.0 | 2.25× faster |
| argmax | 1,024 elements | 1,164.8 | 516.8 | 2.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,765.5 | 1,226.0 | 2.26× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 702.0 | 311.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,850.0 | 2,147.5 | 2.26× faster |
| bitwise xor | 3 elements | 367.2 | 162.5 | 2.26× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 663.5 | 293.5 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 815.0 | 360.5 | 2.26× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,567.0 | 2,020.0 | 2.26× faster |
| bitwise and | 3 elements | 367.4 | 162.5 | 2.26× faster |
| copy | 1,024 elements | 640.0 | 283.0 | 2.26× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,250.0 | 552.0 | 2.26× faster |
| bitwise or | 3 elements | 367.3 | 162.0 | 2.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,803.0 | 1,674.5 | 2.27× faster |
| unique: return counts | 512 elements | 12,295.4 | 5,413.0 | 2.27× faster |
| integer power | 3 elements, int64 | 363.4 | 159.9 | 2.27× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 495.0 | 2.27× faster |
| Output reuse: sign | 8 × 3, float64 | 416.4 | 183.2 | 2.27× faster |
| frombuffer.offset | 1,024 elements | 483.7 | 212.7 | 2.27× faster |
| integer pow | 3 elements, int64 | 363.2 | 159.7 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,706.0 | 749.5 | 2.28× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.5 | 490.5 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 656.0 | 288.0 | 2.28× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 705.0 | 309.5 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,309.0 | 574.5 | 2.28× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 666.5 | 292.5 | 2.28× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,103.0 | 484.0 | 2.28× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,153.5 | 506.0 | 2.28× faster |
| tan | 3 elements | 341.1 | 149.6 | 2.28× faster |
| minimum | 3 elements | 381.3 | 167.2 | 2.28× faster |
| frombuffer.offset | 3 elements | 483.7 | 211.8 | 2.28× faster |
| integer operator.not equal | 1,024 elements, int64 | 631.1 | 276.3 | 2.28× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,317.0 | 576.0 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,454.0 | 1,510.5 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,306.5 | 571.0 | 2.29× faster |
| sin | 3 elements | 341.4 | 149.0 | 2.29× faster |
| integer operator.equal | 1,024 elements, int64 | 611.1 | 266.6 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,438.5 | 8,043.5 | 2.29× faster |
| all | 1,024 elements | 2,011.1 | 876.7 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,745.0 | 1,196.5 | 2.29× faster |
| transpose | 16 × 64 | 361.6 | 157.6 | 2.29× faster |
| Output reuse: sqrt | 8 × 3, float64 | 385.5 | 167.6 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 884.0 | 384.0 | 2.30× faster |
| left shift | 3 elements | 371.9 | 161.4 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,257.0 | 10,952.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,279.0 | 1,420.5 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,524.5 | 1,959.5 | 2.31× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,314.0 | 569.0 | 2.31× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,324.5 | 573.5 | 2.31× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,107.5 | 1,344.5 | 2.31× faster |
| maximum | 3 elements | 380.2 | 164.4 | 2.31× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,229.0 | 531.0 | 2.31× faster |
| right shift | 1,024 elements | 756.9 | 326.9 | 2.32× faster |
| Output reuse: ceil | 8 × 3, float64 | 396.3 | 171.0 | 2.32× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,105.0 | 1,339.5 | 2.32× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,928.0 | 2,125.5 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,032.5 | 445.0 | 2.32× faster |
| Output reuse: floor | 8 × 3, float64 | 399.0 | 171.9 | 2.32× faster |
| repeat | 1,024 elements | 2,858.5 | 1,231.2 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,366.0 | 588.0 | 2.32× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,154.0 | 496.0 | 2.33× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,552.5 | 1,096.8 | 2.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,358.0 | 583.5 | 2.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,597.5 | 686.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,685.5 | 10,595.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,539.0 | 1,948.0 | 2.33× faster |
| copysign | 1,024 elements | 1,257.1 | 538.8 | 2.33× faster |
| left shift | 1,024 elements | 689.4 | 295.4 | 2.33× faster |
| logical and | 3 elements | 377.1 | 161.5 | 2.33× faster |
| where | 1,024 elements | 1,687.0 | 722.2 | 2.34× faster |
| sqrt out | 8 elements | 371.9 | 159.2 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 864.5 | 370.0 | 2.34× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,764.0 | 2,038.5 | 2.34× faster |
| cos | 3 elements | 347.8 | 148.8 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 822.0 | 351.5 | 2.34× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,313.5 | 561.5 | 2.34× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,026.1 | 1,720.3 | 2.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,792.5 | 1,193.0 | 2.34× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,243.0 | 531.0 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,508.0 | 11,323.1 | 2.34× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,765.5 | 2,035.5 | 2.34× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,315.5 | 1,409.5 | 2.35× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,344.0 | 571.0 | 2.35× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,236.9 | 1,374.6 | 2.35× faster |
| isscalar | 3 elements | 679.6 | 288.6 | 2.35× faster |
| integer operator.add | 3 elements, int64 | 393.3 | 166.9 | 2.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,880.5 | 1,645.5 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,920.0 | 2,084.5 | 2.36× faster |
| divmod | 3 elements | 962.3 | 407.6 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 836.0 | 353.5 | 2.36× faster |
| integer power | 1,024 elements, int64 | 2,368.6 | 1,001.2 | 2.37× faster |
| integer pow | 1,024 elements, int64 | 2,371.6 | 1,001.4 | 2.37× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 52,297.5 | 22,058.6 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 733.5 | 309.0 | 2.37× faster |
| Array protocol: pickle | 3 int64 elements | 4,267.1 | 1,797.5 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,895.5 | 2,061.5 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 756.5 | 318.5 | 2.38× faster |
| 3D vector component-wise division | pre-existing rows | 385.7 | 162.3 | 2.38× faster |
| arccos | 3 elements | 338.9 | 142.6 | 2.38× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,267.1 | 532.1 | 2.38× faster |
| integer operator.multiply | 3 elements, int64 | 394.2 | 165.4 | 2.38× faster |
| nonzero | 3 elements | 503.4 | 211.2 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 826.0 | 346.0 | 2.39× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 34,417.2 | 14,413.6 | 2.39× faster |
| Output reuse: positive | 8 × 3, float64 | 395.7 | 165.7 | 2.39× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,387.5 | 579.5 | 2.39× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,218.5 | 508.5 | 2.40× faster |
| integer operator.subtract | 3 elements, int64 | 398.3 | 166.2 | 2.40× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,013.5 | 839.5 | 2.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,312.0 | 547.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,798.5 | 1,999.5 | 2.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,683.0 | 1,117.5 | 2.40× faster |
| integer operator.remainder | 3 elements, int64 | 414.8 | 172.7 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,057.5 | 10,841.5 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 685.0 | 285.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 890.5 | 370.0 | 2.41× faster |
| integer equal | 3 elements, int64 | 364.7 | 151.5 | 2.41× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,819.0 | 2,000.5 | 2.41× faster |
| 2D vector component-wise division | pre-existing rows | 385.7 | 160.1 | 2.41× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,902.3 | 2,446.4 | 2.41× faster |
| operator.floordiv | 3 elements | 414.6 | 171.8 | 2.41× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,395.5 | 1,820.5 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,566.0 | 10,585.0 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,296.0 | 536.5 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,294.0 | 535.5 | 2.42× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,092.7 | 864.9 | 2.42× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 551.1 | 227.5 | 2.42× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 742.5 | 306.5 | 2.42× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,142.5 | 471.5 | 2.42× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,879.0 | 7,369.0 | 2.43× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,712.0 | 705.0 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 899.0 | 370.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,347.5 | 554.5 | 2.43× faster |
| Output reuse: abs | 8 × 3, float64 | 408.8 | 168.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 575.0 | 2.43× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,335.5 | 548.5 | 2.43× faster |
| integer greater equal | 3 elements, int64 | 366.2 | 150.3 | 2.44× faster |
| integer less equal | 3 elements, int64 | 371.0 | 152.1 | 2.44× faster |
| Output reuse: signbit | 8 × 3, float64 | 401.0 | 164.3 | 2.44× faster |
| transpose | 1 × 3 | 363.2 | 148.8 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,941.5 | 2,024.0 | 2.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,299.0 | 532.0 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,259.0 | 515.0 | 2.44× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 929.4 | 379.9 | 2.45× faster |
| operator.right shift | 1,024 elements | 781.6 | 319.3 | 2.45× faster |
| integer not equal | 3 elements, int64 | 364.6 | 148.9 | 2.45× faster |
| operator.left shift | 1,024 elements | 703.2 | 287.1 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,907.0 | 1,594.0 | 2.45× faster |
| invert | 3 elements | 329.5 | 134.4 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,126.0 | 1,681.5 | 2.45× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,461.0 | 1,817.5 | 2.45× faster |
| arctan | 1,024 elements | 6,193.2 | 2,522.6 | 2.46× faster |
| integer negative | 3 elements, int64 | 334.1 | 136.0 | 2.46× faster |
| isscalar | 1,024 elements | 676.5 | 275.3 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,285.5 | 523.0 | 2.46× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,330.0 | 540.5 | 2.46× faster |
| Arguments: astype dtype | 512 × 3, float64 | 2,083.4 | 846.5 | 2.46× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,350.0 | 548.5 | 2.46× faster |
| bitwise not | 3 elements | 329.5 | 133.8 | 2.46× faster |
| integer positive | 3 elements, int64 | 327.9 | 133.1 | 2.46× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,304.0 | 528.5 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 877.5 | 355.5 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,859.5 | 1,158.0 | 2.47× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,223.5 | 5,352.5 | 2.47× faster |
| Arguments: tobytes order | 8 × 3, float64 | 380.8 | 154.1 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 834.5 | 337.5 | 2.47× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,302.0 | 526.5 | 2.47× faster |
| bitwise invert | 3 elements | 329.4 | 133.2 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 857.5 | 346.5 | 2.47× faster |
| integer operator.power | 1,024 elements, int64 | 2,378.3 | 960.8 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,581.5 | 9,517.5 | 2.48× faster |
| integer less | 3 elements, int64 | 369.0 | 148.9 | 2.48× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,373.0 | 553.5 | 2.48× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,270.7 | 914.3 | 2.48× faster |
| less | 3 elements | 379.3 | 152.7 | 2.48× faster |
| arcsin | 1,024 elements | 6,184.8 | 2,489.2 | 2.48× faster |
| random.randint | 1,024 elements | 11,747.7 | 4,727.6 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,974.5 | 9,244.0 | 2.49× faster |
| integer greater | 3 elements, int64 | 370.0 | 148.8 | 2.49× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,390.5 | 558.0 | 2.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,832.0 | 734.5 | 2.49× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,357.0 | 543.5 | 2.50× faster |
| not equal | 3 elements | 379.7 | 152.0 | 2.50× faster |
| result type | 1,024 elements | 183.7 | 73.5 | 2.50× faster |
| less equal | 3 elements | 377.3 | 150.9 | 2.50× faster |
| greater equal | 3 elements | 378.1 | 151.0 | 2.50× faster |
| logical not | 3 elements | 339.3 | 135.5 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,333.5 | 532.5 | 2.50× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,857.0 | 741.2 | 2.51× faster |
| positive | 3 elements | 334.4 | 133.3 | 2.51× faster |
| greater | 3 elements | 378.2 | 150.7 | 2.51× faster |
| log1p | 1,024 elements | 8,365.1 | 3,332.5 | 2.51× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,308.0 | 521.0 | 2.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,351.0 | 1,732.0 | 2.51× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,344.5 | 535.0 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,211.5 | 482.0 | 2.51× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,905.5 | 1,155.5 | 2.51× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,927.0 | 1,163.5 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,301.5 | 517.0 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 893.0 | 354.5 | 2.52× faster |
| operator.right shift | 3 elements | 398.4 | 158.1 | 2.52× faster |
| result type | 3 elements | 183.5 | 72.8 | 2.52× faster |
| sign | 3 elements | 341.6 | 135.5 | 2.52× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,110.5 | 1,233.0 | 2.52× faster |
| integer maximum | 3 elements, int64 | 371.4 | 147.2 | 2.52× faster |
| unravel index | 3 elements | 802.9 | 317.9 | 2.53× faster |
| round.decimals | 3 elements | 2,251.9 | 890.3 | 2.53× faster |
| shape | 3 elements | 209.2 | 82.6 | 2.53× faster |
| Output reuse: equal | 512 × 3, float64 | 938.0 | 370.1 | 2.53× faster |
| Arguments: unique equal nan | 512 elements | 10,792.9 | 4,258.2 | 2.53× faster |
| shape | 1,024 elements | 209.7 | 82.7 | 2.54× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,896.9 | 3,507.2 | 2.54× faster |
| integer operator.bitwise and | 3 elements, int64 | 397.8 | 156.8 | 2.54× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,373.5 | 541.0 | 2.54× faster |
| equal | 3 elements | 382.6 | 150.7 | 2.54× faster |
| interp.unordered | 3 elements | 805.5 | 317.1 | 2.54× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,026.0 | 1,978.5 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,010.0 | 1,972.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,247.0 | 2,064.0 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,001.0 | 1,571.5 | 2.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,920.5 | 2,716.5 | 2.55× faster |
| operator.xor | 3 elements | 400.1 | 157.0 | 2.55× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,930.0 | 1,540.5 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,084.0 | 3,167.0 | 2.55× faster |
| integer operator.bitwise or | 3 elements, int64 | 398.0 | 155.9 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,431.5 | 9,569.5 | 2.55× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,464.0 | 3,314.5 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,206.5 | 1,255.0 | 2.55× faster |
| integer absolute | 3 elements, int64 | 330.2 | 129.2 | 2.56× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,210.6 | 1,647.0 | 2.56× faster |
| Output reuse: isnan | 8 × 3, float64 | 422.1 | 165.1 | 2.56× faster |
| integer abs | 3 elements, int64 | 330.2 | 129.1 | 2.56× faster |
| Output reuse: hypot | 8 × 3, float64 | 827.2 | 322.8 | 2.56× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,995.7 | 778.0 | 2.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,929.0 | 1,530.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,248.5 | 486.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,806.0 | 1,481.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,396.0 | 542.5 | 2.57× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,102.5 | 8,188.0 | 2.58× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,415.0 | 549.0 | 2.58× faster |
| around.decimals | 3 elements | 2,283.7 | 885.8 | 2.58× faster |
| Output reuse: rint | 8 × 3, float64 | 435.2 | 168.7 | 2.58× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,325.0 | 513.5 | 2.58× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,523.0 | 590.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,093.0 | 1,197.5 | 2.58× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,036.5 | 2,723.5 | 2.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,173.5 | 1,228.0 | 2.58× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,334.0 | 516.0 | 2.59× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,349.0 | 2,069.0 | 2.59× faster |
| diff | 1,024 elements | 2,207.7 | 853.0 | 2.59× faster |
| operator.left shift | 3 elements | 403.6 | 155.9 | 2.59× faster |
| log2 | 1,024 elements | 7,387.7 | 2,850.6 | 2.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,135.5 | 1,595.5 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,476.0 | 9,042.0 | 2.60× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 396.3 | 152.6 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,439.0 | 554.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,172.0 | 450.5 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,408.5 | 3,232.0 | 2.60× faster |
| reshape | 1,024 elements | 647.5 | 248.8 | 2.60× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,088.5 | 1,186.0 | 2.60× faster |
| matmul | 1,024 elements | 865.3 | 332.1 | 2.61× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,349.0 | 517.5 | 2.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,269.0 | 486.5 | 2.61× faster |
| integer minimum | 3 elements, int64 | 388.6 | 148.9 | 2.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,425.0 | 546.0 | 2.61× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,347.5 | 516.0 | 2.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,290.5 | 493.5 | 2.61× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,002.0 | 6,879.5 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,427.0 | 2,073.0 | 2.62× faster |
| interp | 3 elements | 806.5 | 308.0 | 2.62× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,920.0 | 1,496.5 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,341.5 | 2,038.5 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.0 | 2,039.0 | 2.62× faster |
| Output reuse: sign | 512 × 3, float64 | 1,618.9 | 616.9 | 2.62× faster |
| dot | 1,024 elements | 613.3 | 233.4 | 2.63× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,380.0 | 2,046.5 | 2.63× faster |
| Output reuse: isfinite | 8 × 3, float64 | 432.8 | 164.6 | 2.63× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,314.0 | 2,019.0 | 2.63× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,476.5 | 2,075.0 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,392.5 | 527.5 | 2.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,330.0 | 9,588.5 | 2.64× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,803.5 | 4,088.0 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,430.5 | 2,053.5 | 2.64× faster |
| Arguments: index range | 512 × 3, float64 | 26,767.8 | 10,116.8 | 2.65× faster |
| Output reuse: fabs | 8 × 3, float64 | 431.1 | 162.9 | 2.65× faster |
| integer operator.power | 3 elements, int64 | 404.5 | 152.8 | 2.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,956.5 | 6,393.0 | 2.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,978.0 | 6,397.5 | 2.65× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,452.5 | 546.0 | 2.66× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,842.0 | 1,820.0 | 2.66× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,233.4 | 3,470.3 | 2.66× faster |
| Output reuse: invert | 8 × 3, int64 | 427.6 | 160.5 | 2.66× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,363.5 | 511.5 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,281.5 | 1,230.0 | 2.67× faster |
| count nonzero | 3 elements | 270.0 | 101.2 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,093.5 | 409.5 | 2.67× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,930.5 | 9,329.5 | 2.67× faster |
| vstack | 1,024 elements | 2,562.8 | 957.6 | 2.68× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,414.5 | 527.5 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,377.0 | 513.0 | 2.68× faster |
| sqrt | 3 elements | 327.5 | 122.0 | 2.68× faster |
| linspace: dtype=bool | 512 samples | 5,921.4 | 2,205.1 | 2.69× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,101.0 | 410.0 | 2.69× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,354.0 | 503.0 | 2.69× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,340.0 | 497.0 | 2.70× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.0 | 410.5 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,375.5 | 1,251.5 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,280.0 | 474.0 | 2.70× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,689.0 | 6,886.5 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,034.0 | 1,483.5 | 2.72× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,859.9 | 4,728.7 | 2.72× faster |
| Output reuse: negative | 8 × 3, float64 | 450.3 | 165.5 | 2.72× faster |
| isposinf | 1,024 elements | 2,168.8 | 797.0 | 2.72× faster |
| argwhere | 1,024 elements | 5,232.3 | 1,921.1 | 2.72× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,966.0 | 721.5 | 2.72× faster |
| in-place right shift | 1,024 elements | 1,373.5 | 504.0 | 2.73× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,054.0 | 6,240.0 | 2.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,261.5 | 461.0 | 2.74× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 759.5 | 277.5 | 2.74× faster |
| integer operator.not equal | 3 elements, int64 | 394.2 | 144.0 | 2.74× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,314.0 | 480.0 | 2.74× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,111.0 | 6,244.0 | 2.74× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.5 | 405.5 | 2.74× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,562.0 | 6,764.5 | 2.74× faster |
| integer operator.greater equal | 3 elements, int64 | 395.1 | 143.9 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,357.0 | 494.0 | 2.75× faster |
| integer operator.invert | 3 elements, int64 | 349.3 | 127.0 | 2.75× faster |
| linspace: dtype=float64 | 512 samples | 5,370.0 | 1,951.1 | 2.75× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,268.5 | 1,547.0 | 2.76× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,343.0 | 2,295.5 | 2.76× faster |
| Output reuse: isinf | 8 × 3, float64 | 447.3 | 161.6 | 2.77× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,203.9 | 434.5 | 2.77× faster |
| arccos | 1,024 elements | 6,358.8 | 2,294.7 | 2.77× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,549.7 | 3,442.2 | 2.77× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,516.0 | 2,346.5 | 2.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,311.0 | 472.0 | 2.78× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,259.6 | 813.4 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,331.0 | 479.0 | 2.78× faster |
| nonzero | 1,024 elements | 2,896.0 | 1,041.8 | 2.78× faster |
| array equiv | 1,024 elements | 1,882.5 | 677.0 | 2.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,343.5 | 483.0 | 2.78× faster |
| integer operator.negative | 3 elements, int64 | 353.2 | 126.6 | 2.79× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.5 | 397.5 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,310.0 | 1,542.5 | 2.79× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,534.5 | 549.0 | 2.80× faster |
| ones | 1,024 elements | 1,075.6 | 384.8 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,579.5 | 1,994.0 | 2.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,382.5 | 494.0 | 2.80× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,609.0 | 7,006.0 | 2.80× faster |
| negative | 3 elements | 343.4 | 122.5 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,318.5 | 1,538.5 | 2.81× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,141.5 | 406.5 | 2.81× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,428.5 | 2,287.0 | 2.81× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.5 | 397.5 | 2.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,570.5 | 1,980.5 | 2.81× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,160.5 | 412.5 | 2.81× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,436.5 | 510.5 | 2.81× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,501.5 | 1,599.5 | 2.81× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,119.0 | 397.5 | 2.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,102.0 | 391.0 | 2.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,126.5 | 1,108.0 | 2.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,063.0 | 4,624.0 | 2.83× faster |
| array equal | 1,024 elements | 1,643.3 | 581.4 | 2.83× faster |
| linspace: dtype=int64 | 512 samples | 6,695.7 | 2,367.8 | 2.83× faster |
| sort | 3 elements, non-monotonic | 799.5 | 282.3 | 2.83× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,143.5 | 6,748.0 | 2.84× faster |
| fliplr | 3 elements | 347.0 | 122.3 | 2.84× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,317.5 | 1,169.0 | 2.84× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,839.5 | 5,229.0 | 2.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,041.5 | 1,069.5 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,261.0 | 443.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,351.0 | 474.5 | 2.85× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 767.5 | 269.0 | 2.85× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,127.0 | 395.0 | 2.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,570.5 | 1,600.5 | 2.86× faster |
| fliplr | 1,024 elements | 348.7 | 122.1 | 2.86× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,576.5 | 5,447.5 | 2.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,466.5 | 512.5 | 2.86× faster |
| integer true divide | 3 elements, int64 | 833.3 | 291.1 | 2.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,129.5 | 394.5 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,423.0 | 1,544.5 | 2.86× faster |
| in-place mod | 3 elements | 925.5 | 323.0 | 2.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,434.5 | 500.5 | 2.87× faster |
| integer operator.positive | 3 elements, int64 | 348.0 | 121.3 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,412.5 | 2,234.5 | 2.87× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,105.5 | 384.0 | 2.88× faster |
| integer divide | 3 elements, int64 | 836.1 | 290.3 | 2.88× faster |
| integer operator.less equal | 3 elements, int64 | 422.0 | 146.4 | 2.88× faster |
| 3D vector unary plus | pre-existing rows | 354.1 | 122.8 | 2.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,415.0 | 490.5 | 2.88× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,407.5 | 1,527.5 | 2.89× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.5 | 384.5 | 2.89× faster |
| integer positive | 1,024 elements, int64 | 575.9 | 199.3 | 2.89× faster |
| 2D vector absolute value | pre-existing rows | 346.6 | 119.9 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,582.5 | 1,581.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,471.0 | 1,197.5 | 2.90× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,204.5 | 415.5 | 2.90× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,514.2 | 5,004.4 | 2.90× faster |
| absolute | 3 elements | 346.6 | 119.3 | 2.91× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.0 | 381.0 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,767.0 | 1,981.5 | 2.91× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,552.5 | 1,220.5 | 2.91× faster |
| integer operator.greater | 3 elements, int64 | 424.4 | 145.8 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,342.0 | 460.5 | 2.91× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.5 | 429.0 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,810.0 | 1,992.0 | 2.92× faster |
| 3D vector absolute value | pre-existing rows | 346.6 | 118.7 | 2.92× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,244.0 | 425.5 | 2.92× faster |
| random.rand | 3 elements | 512.7 | 175.2 | 2.93× faster |
| in-place bitwise and | 1,024 elements | 1,164.0 | 397.5 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,431.0 | 1,513.0 | 2.93× faster |
| integer operator.equal | 3 elements, int64 | 423.8 | 144.7 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,470.0 | 1,525.5 | 2.93× faster |
| abs | 3 elements | 348.2 | 118.8 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,486.5 | 1,530.5 | 2.93× faster |
| linspace: retstep=True | 512 samples | 4,936.9 | 1,682.2 | 2.93× faster |
| vecdot | 1,024 elements | 808.5 | 275.4 | 2.94× faster |
| integer operator.absolute | 3 elements, int64 | 350.6 | 119.4 | 2.94× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,594.5 | 1,564.5 | 2.94× faster |
| 2D vector unary plus | pre-existing rows | 353.7 | 120.4 | 2.94× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,879.6 | 4,383.8 | 2.94× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.5 | 425.5 | 2.94× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,205.0 | 410.0 | 2.94× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,580.8 | 876.9 | 2.94× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,778.0 | 2,642.5 | 2.94× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,285.0 | 5,192.5 | 2.94× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,815.5 | 1,295.5 | 2.95× faster |
| integer operator.less | 3 elements, int64 | 423.4 | 143.7 | 2.95× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,358.5 | 461.0 | 2.95× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,359.0 | 461.0 | 2.95× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,128.5 | 382.5 | 2.95× faster |
| column stack | 3 elements | 1,746.6 | 592.0 | 2.95× faster |
| reshape | 3 elements | 673.2 | 228.1 | 2.95× faster |
| flatnonzero | 1,024 elements | 3,398.1 | 1,150.4 | 2.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,740.5 | 2,618.5 | 2.96× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,124.5 | 380.0 | 2.96× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,312.0 | 443.0 | 2.96× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,261.0 | 424.5 | 2.97× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,526.9 | 513.2 | 2.98× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,127.5 | 378.5 | 2.98× faster |
| inner | 1,024 elements | 847.9 | 284.4 | 2.98× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,043.6 | 349.5 | 2.99× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,714.5 | 1,241.5 | 2.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,525.5 | 1,512.0 | 2.99× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,263.0 | 1,423.0 | 3.00× faster |
| isneginf | 1,024 elements | 1,746.0 | 581.9 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,584.5 | 1,526.5 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,275.0 | 424.0 | 3.01× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,336.0 | 444.0 | 3.01× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,569.5 | 1,186.0 | 3.01× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,462.0 | 2,145.0 | 3.01× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,255.5 | 1,412.0 | 3.01× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,778.0 | 1,252.5 | 3.02× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,245.5 | 412.5 | 3.02× faster |
| Output reuse: clip | 8 × 3, float64 | 1,855.5 | 614.2 | 3.02× faster |
| expm1 | 1,024 elements | 7,467.8 | 2,469.6 | 3.02× faster |
| Output reuse: maximum | 8 × 3, float64 | 665.0 | 219.9 | 3.02× faster |
| in-place left shift | 1,024 elements | 1,203.0 | 397.0 | 3.03× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,519.1 | 1,490.5 | 3.03× faster |
| operator.matmul | 1,024 elements | 906.8 | 298.6 | 3.04× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,282.5 | 422.0 | 3.04× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,073.5 | 4,959.0 | 3.04× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,587.0 | 2,166.5 | 3.04× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,243.0 | 408.5 | 3.04× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,476.5 | 1,471.0 | 3.04× faster |
| diff | 3 elements | 1,671.6 | 549.1 | 3.04× faster |
| stack | 1,024 elements | 2,575.8 | 845.9 | 3.05× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,346.0 | 442.0 | 3.05× faster |
| flatnonzero | 3 elements | 915.0 | 300.1 | 3.05× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,624.0 | 1,514.5 | 3.05× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,330.0 | 435.5 | 3.05× faster |
| integer operator.true divide | 3 elements, int64 | 854.5 | 279.7 | 3.06× faster |
| in-place floor divide | 3 elements | 935.5 | 306.0 | 3.06× faster |
| around | 1,024 elements | 1,371.1 | 448.3 | 3.06× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,860.4 | 608.2 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,105.5 | 1,015.0 | 3.06× faster |
| argmin | 1,024 elements | 1,177.2 | 384.7 | 3.06× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,321.5 | 431.5 | 3.06× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,641.3 | 4,453.4 | 3.06× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,794.0 | 1,238.0 | 3.06× faster |
| operator.divmod | 1,024 elements | 10,140.3 | 3,307.6 | 3.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,778.5 | 1,229.5 | 3.07× faster |
| integer divmod | 1,024 elements, int64 | 10,084.0 | 3,279.4 | 3.07× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,314.0 | 427.0 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,900.5 | 1,267.5 | 3.08× faster |
| squared length | 1,024 elements | 709.6 | 230.5 | 3.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,598.0 | 6,998.0 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,778.5 | 1,224.0 | 3.09× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,317.5 | 426.5 | 3.09× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,874.8 | 606.3 | 3.09× faster |
| bool | scalar 3 | 257.6 | 83.3 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,407.0 | 1,425.0 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,770.5 | 1,218.5 | 3.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,794.0 | 1,224.0 | 3.10× faster |
| bool | scalar 1,024 | 257.6 | 83.1 | 3.10× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,497.2 | 482.9 | 3.10× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,249.5 | 403.0 | 3.10× faster |
| array equiv | 3 elements | 1,482.2 | 477.6 | 3.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,454.0 | 1,434.0 | 3.11× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,435.5 | 1,425.5 | 3.11× faster |
| Output reuse: fmax | 8 × 3, float64 | 660.6 | 211.8 | 3.12× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 369.0 | 118.3 | 3.12× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,337.0 | 428.0 | 3.12× faster |
| integer operator.positive | 1,024 elements, int64 | 594.6 | 190.1 | 3.13× faster |
| integer floor divide | 1,024 elements, int64 | 8,339.1 | 2,665.8 | 3.13× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,314.5 | 420.0 | 3.13× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,043.5 | 2,248.0 | 3.13× faster |
| operator.floordiv | 1,024 elements | 8,337.9 | 2,658.7 | 3.14× faster |
| ptp | 1,024 elements | 2,511.0 | 800.1 | 3.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,299.5 | 413.5 | 3.14× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,483.5 | 5,879.0 | 3.14× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,409.5 | 448.0 | 3.15× faster |
| round | 1,024 elements | 1,259.3 | 400.1 | 3.15× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,438.5 | 6,803.5 | 3.15× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,057.5 | 1,604.5 | 3.15× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,351.0 | 428.5 | 3.15× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,040.0 | 1,281.0 | 3.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,932.5 | 1,246.5 | 3.15× faster |
| nanmin | 1,024 elements, finite/NaN | 2,809.1 | 890.2 | 3.16× faster |
| distance | 1,024 elements | 2,243.5 | 709.2 | 3.16× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,017.5 | 1,267.5 | 3.17× faster |
| Output reuse: fmin | 8 × 3, float64 | 659.8 | 207.9 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,347.5 | 423.5 | 3.18× faster |
| Output reuse: negative | 512 × 3, float64 | 1,386.6 | 435.5 | 3.18× faster |
| Array method: sum | 1,024 elements | 778.6 | 244.5 | 3.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,451.5 | 455.5 | 3.19× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,416.0 | 7,014.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,362.0 | 426.0 | 3.20× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 668.5 | 209.0 | 3.20× faster |
| 2D vector negation | pre-existing rows | 362.7 | 113.3 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,317.5 | 411.5 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,330.5 | 415.0 | 3.21× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,405.3 | 437.5 | 3.21× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,880.0 | 1,207.5 | 3.21× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,301.5 | 405.0 | 3.21× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,298.5 | 403.5 | 3.22× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,426.7 | 443.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,027.5 | 1,250.5 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,941.5 | 1,220.5 | 3.23× faster |
| Arguments: searchsorted right | 512 elements | 986.2 | 304.7 | 3.24× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,951.5 | 1,220.0 | 3.24× faster |
| diag | 3 elements | 1,150.5 | 355.1 | 3.24× faster |
| broadcast arrays | 1,024 elements | 1,141.7 | 352.2 | 3.24× faster |
| eye | 2 × 2 | 1,103.0 | 340.2 | 3.24× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,479.5 | 1,073.0 | 3.24× faster |
| in-place power | 3 elements | 448.0 | 138.0 | 3.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,467.0 | 1,375.0 | 3.25× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 681.3 | 209.5 | 3.25× faster |
| 3D vector negation | pre-existing rows | 363.7 | 111.8 | 3.25× faster |
| vstack | 3 elements | 1,980.8 | 608.5 | 3.26× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 656.7 | 201.6 | 3.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,389.5 | 426.5 | 3.26× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,359.0 | 417.0 | 3.26× faster |
| log10 | 1,024 elements | 9,333.4 | 2,858.2 | 3.27× faster |
| full | 1,024 elements | 987.9 | 302.4 | 3.27× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,492.7 | 456.6 | 3.27× faster |
| diag | 32 elements | 1,486.3 | 454.1 | 3.27× faster |
| broadcast arrays | 3 elements | 1,150.2 | 351.1 | 3.28× faster |
| array equal | 3 elements | 1,253.3 | 381.4 | 3.29× faster |
| nanmax | 1,024 elements, finite/NaN | 2,902.3 | 882.6 | 3.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,950.5 | 6,978.5 | 3.29× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,914.7 | 582.0 | 3.29× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,823.1 | 553.7 | 3.29× faster |
| Output reuse: minimum | 8 × 3, float64 | 666.9 | 202.2 | 3.30× faster |
| Array method: max | 3 elements | 537.4 | 162.7 | 3.30× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,882.0 | 871.9 | 3.31× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,350.5 | 408.5 | 3.31× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,288.0 | 389.0 | 3.31× faster |
| moveaxis | 1 × 3 | 2,088.3 | 629.5 | 3.32× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,206.5 | 1,564.5 | 3.33× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,444.3 | 7,945.9 | 3.33× faster |
| Arguments: index range | 8 × 3, float64 | 2,124.9 | 637.5 | 3.33× faster |
| Array method: prod | 3 elements | 700.9 | 210.2 | 3.33× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,151.0 | 5,738.0 | 3.34× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,788.0 | 1,134.5 | 3.34× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,683.5 | 504.0 | 3.34× faster |
| full like | 1,024 elements | 1,151.2 | 344.6 | 3.34× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,565.7 | 3,461.1 | 3.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,876.0 | 1,159.5 | 3.34× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,047.0 | 1,207.0 | 3.35× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,132.6 | 933.8 | 3.35× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,690.7 | 502.1 | 3.37× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,672.4 | 4,058.4 | 3.37× faster |
| Output reuse: copysign | 8 × 3, float64 | 631.4 | 187.4 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,743.0 | 3,483.0 | 3.37× faster |
| Array method: min | 3 elements | 538.1 | 159.0 | 3.38× faster |
| Array protocol: contains | 1,024 int64 elements | 1,858.6 | 548.9 | 3.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,487.0 | 1,325.0 | 3.39× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,060.5 | 1,788.5 | 3.39× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,109.5 | 327.0 | 3.39× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,366.5 | 402.0 | 3.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,793.5 | 1,115.5 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,348.5 | 396.5 | 3.40× faster |
| moveaxis | 16 × 64 | 2,135.4 | 627.6 | 3.40× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,470.0 | 432.0 | 3.40× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,035.5 | 1,773.5 | 3.40× faster |
| Arguments: fromiter count | 512 Python integers | 10,409.0 | 3,051.4 | 3.41× faster |
| ones like | 1,024 elements | 1,425.8 | 417.6 | 3.41× faster |
| cumsum | 1,024 elements | 4,013.2 | 1,173.1 | 3.42× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,266.0 | 1,831.0 | 3.42× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,473.2 | 721.8 | 3.43× faster |
| where(condition): 2d | 512 × 2 | 5,485.4 | 1,597.2 | 3.43× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,707.1 | 497.0 | 3.43× faster |
| eye | 32 × 32 | 1,482.6 | 431.3 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,432.0 | 3,613.5 | 3.44× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,005.1 | 871.6 | 3.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,236.5 | 1,228.5 | 3.45× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,114.0 | 612.0 | 3.45× faster |
| Output reuse: argmin | 8 × 3, float64 | 901.8 | 260.3 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,531.0 | 3,322.5 | 3.47× faster |
| stack | 3 elements | 1,814.4 | 522.2 | 3.47× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,217.0 | 349.5 | 3.48× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,506.1 | 719.4 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,907.0 | 3,418.0 | 3.48× faster |
| rollaxis | 16 × 64 | 625.4 | 179.4 | 3.49× faster |
| Arguments: diff order axis | 512 × 3, float64 | 11,084.3 | 3,176.3 | 3.49× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,428.0 | 409.0 | 3.49× faster |
| Output reuse: abs | 512 × 3, float64 | 1,680.9 | 480.5 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 1,165.5 | 333.0 | 3.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,436.5 | 410.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,433.5 | 1,835.0 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,718.0 | 3,627.5 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,384.5 | 3,245.0 | 3.51× faster |
| trace | 32 × 32 | 1,087.2 | 309.6 | 3.51× faster |
| cross | 1,024 × 3 | 22,523.8 | 6,410.2 | 3.51× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,013.0 | 5,980.0 | 3.51× faster |
| ix  | 1,024 elements | 1,892.5 | 537.6 | 3.52× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,616.0 | 5,558.0 | 3.53× faster |
| sin | 1,024 elements | 6,786.2 | 1,920.6 | 3.53× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,214.3 | 909.3 | 3.53× faster |
| Array method: any | 3 elements | 1,160.8 | 328.0 | 3.54× faster |
| rollaxis | 1 × 3 | 623.1 | 175.9 | 3.54× faster |
| Output reuse: less | 8 × 3, float64 | 643.8 | 181.7 | 3.54× faster |
| Output reuse: equal | 8 × 3, float64 | 651.2 | 183.6 | 3.55× faster |
| in-place bitwise or | 1,024 elements | 1,192.5 | 335.0 | 3.56× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,185.0 | 332.5 | 3.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,369.0 | 384.0 | 3.57× faster |
| Output reuse: not equal | 8 × 3, float64 | 653.8 | 183.3 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,619.5 | 1,294.0 | 3.57× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,399.9 | 671.3 | 3.58× faster |
| sin out | 512 elements | 4,027.4 | 1,125.1 | 3.58× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,249.5 | 349.0 | 3.58× faster |
| Output reuse: greater | 8 × 3, float64 | 655.1 | 182.6 | 3.59× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,472.0 | 5,983.0 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,055.5 | 3,634.0 | 3.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,883.0 | 5,531.5 | 3.59× faster |
| Output reuse: greater equal | 8 × 3, float64 | 644.5 | 179.3 | 3.59× faster |
| intp | scalar 1,024 | 293.0 | 81.5 | 3.60× faster |
| take | 3 elements | 885.3 | 246.0 | 3.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,634.0 | 1,287.5 | 3.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,901.0 | 3,580.0 | 3.60× faster |
| intp | scalar 3 | 293.2 | 81.3 | 3.61× faster |
| Output reuse: less equal | 8 × 3, float64 | 649.1 | 179.7 | 3.61× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,586.0 | 1,544.0 | 3.62× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,559.5 | 7,599.0 | 3.63× faster |
| trace | 1 × 3 | 1,054.2 | 290.5 | 3.63× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,439.0 | 2,596.9 | 3.63× faster |
| ix  | 3 elements | 1,884.1 | 518.2 | 3.64× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,633.9 | 449.3 | 3.64× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,706.0 | 1,018.8 | 3.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,831.0 | 1,326.5 | 3.64× faster |
| linspace: endpoint=False | 512 samples | 4,558.2 | 1,251.2 | 3.64× faster |
| fromiter | 1,024 elements | 19,995.0 | 5,484.9 | 3.65× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,881.5 | 5,999.0 | 3.65× faster |
| int64 | scalar 3 | 297.1 | 81.4 | 3.65× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,500.4 | 2,601.6 | 3.65× faster |
| Output reuse: argmax | 8 × 3, float64 | 957.1 | 262.0 | 3.65× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,629.3 | 993.3 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,730.0 | 3,203.5 | 3.66× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,653.0 | 995.4 | 3.67× faster |
| Output reuse: cos | 512 × 3, float64 | 11,835.8 | 3,223.7 | 3.67× faster |
| outer | 1,024 elements | 11,331.4 | 3,086.1 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,671.5 | 3,178.5 | 3.67× faster |
| cos | 1,024 elements | 7,559.0 | 2,056.8 | 3.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,578.0 | 1,245.5 | 3.68× faster |
| Array protocol: iter | 1,024 int64 elements | 28,813.2 | 7,831.3 | 3.68× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,704.8 | 1,005.9 | 3.68× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,651.3 | 448.3 | 3.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,564.0 | 1,238.0 | 3.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.5 | 1,544.0 | 3.69× faster |
| int64 | scalar 1,024 | 298.1 | 80.7 | 3.69× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,655.0 | 1,523.5 | 3.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,649.5 | 1,521.5 | 3.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,618.0 | 1,241.5 | 3.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,688.0 | 1,260.0 | 3.72× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,263.8 | 607.3 | 3.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,580.0 | 1,227.0 | 3.73× faster |
| hstack | 1,024 elements | 1,968.1 | 527.1 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,389.0 | 3,045.0 | 3.74× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,229.5 | 3.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,906.5 | 3,176.0 | 3.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,595.0 | 1,225.0 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,682.5 | 1,246.5 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,341.5 | 3,012.0 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,056.5 | 3,193.5 | 3.78× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,754.5 | 5,756.5 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,625.5 | 1,222.0 | 3.79× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,348.0 | 880.8 | 3.80× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,110.5 | 3,445.7 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,614.0 | 3,566.5 | 3.82× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,453.5 | 642.5 | 3.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,964.0 | 1,037.0 | 3.82× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,947.7 | 509.4 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,303.5 | 3,209.0 | 3.83× faster |
| fabs | 1,024 elements | 1,754.7 | 457.6 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,690.0 | 3,565.0 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,098.5 | 2,888.0 | 3.84× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 831.5 | 215.8 | 3.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,295.0 | 3,187.5 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,776.0 | 3,571.0 | 3.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,764.5 | 1,494.0 | 3.86× faster |
| degrees | 1,024 elements | 1,725.1 | 446.0 | 3.87× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,824.5 | 1,505.0 | 3.87× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,177.0 | 1,078.5 | 3.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,535.5 | 1,428.5 | 3.88× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,119.0 | 1,060.5 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,180.0 | 2,871.0 | 3.89× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,679.0 | 1,458.0 | 3.90× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,132.0 | 1,316.0 | 3.90× faster |
| full like | 3 elements | 881.9 | 226.1 | 3.90× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,553.5 | 1,422.0 | 3.91× faster |
| rad2deg | 1,024 elements | 1,729.6 | 440.7 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,880.0 | 3,531.5 | 3.93× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,281.5 | 325.8 | 3.93× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,780.0 | 1,469.0 | 3.93× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,213.0 | 308.0 | 3.94× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,211.5 | 561.0 | 3.94× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,991.0 | 1,007.0 | 3.96× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,847.1 | 970.6 | 3.96× faster |
| expand dims | 1,024 elements | 1,298.4 | 326.8 | 3.97× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,778.2 | 7,494.3 | 3.97× faster |
| ravel multi index | 3 elements | 1,033.9 | 260.2 | 3.97× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,550.5 | 641.0 | 3.98× faster |
| amin | 1,024 elements | 1,441.0 | 362.0 | 3.98× faster |
| positive | 1,024 elements | 802.4 | 201.0 | 3.99× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,155.0 | 539.5 | 3.99× faster |
| clip | 1,024 elements | 2,281.6 | 570.3 | 4.00× faster |
| expand dims | 3 elements | 1,305.1 | 326.2 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,106.5 | 1,273.5 | 4.01× faster |
| 2D vector addition | indexed row, tuple as left operand | 877.3 | 218.7 | 4.01× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 875.4 | 218.1 | 4.01× faster |
| tan | 1,024 elements | 8,092.1 | 2,012.5 | 4.02× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 860.5 | 214.0 | 4.02× faster |
| Output reuse: radians | 512 × 3, float64 | 2,398.7 | 596.5 | 4.02× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,469.5 | 614.0 | 4.02× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,489.0 | 618.5 | 4.02× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 866.8 | 215.2 | 4.03× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,081.5 | 1,261.5 | 4.03× faster |
| bincount | 1,024 elements | 1,282.6 | 316.8 | 4.05× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,824.3 | 7,116.2 | 4.05× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,471.5 | 610.0 | 4.05× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 882.3 | 217.6 | 4.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,299.5 | 2,781.5 | 4.06× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,335.5 | 574.5 | 4.07× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,401.0 | 590.5 | 4.07× faster |
| identity | 2 × 2 | 1,485.0 | 364.0 | 4.08× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 894.5 | 218.6 | 4.09× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,362.8 | 1,797.1 | 4.10× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,524.0 | 614.5 | 4.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,623.5 | 1,612.5 | 4.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,222.0 | 2,726.0 | 4.12× faster |
| 2D vector addition | indexed row, tuple as right operand | 887.1 | 215.1 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,086.5 | 3,168.5 | 4.13× faster |
| deg2rad | 1,024 elements | 1,725.3 | 416.7 | 4.14× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 869.7 | 209.8 | 4.15× faster |
| amax | 1,024 elements | 1,447.8 | 349.2 | 4.15× faster |
| Output reuse: tan | 512 × 3, float64 | 11,963.7 | 2,883.7 | 4.15× faster |
| radians | 1,024 elements | 1,727.4 | 416.3 | 4.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,150.5 | 3,166.5 | 4.15× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,453.0 | 590.5 | 4.15× faster |
| linalg.det | 32 × 32 | 9,574.5 | 2,304.2 | 4.16× faster |
| 3D vector addition | indexed row, tuple as left operand | 916.3 | 220.5 | 4.16× faster |
| determinant | 32 × 32 | 9,528.1 | 2,286.8 | 4.17× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 835.9 | 200.3 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,155.5 | 516.5 | 4.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,532.5 | 606.0 | 4.18× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,641.2 | 2,067.0 | 4.18× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,371.0 | 567.0 | 4.18× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,427.5 | 580.5 | 4.18× faster |
| Array protocol: iter | 3 int64 elements | 587.3 | 140.3 | 4.19× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,295.0 | 546.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,442.0 | 579.0 | 4.22× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,328.5 | 551.5 | 4.22× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,314.0 | 548.0 | 4.22× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,299.5 | 544.5 | 4.22× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 927.1 | 219.5 | 4.22× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,332.0 | 552.0 | 4.22× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,376.5 | 562.5 | 4.22× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 912.3 | 215.8 | 4.23× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,346.5 | 555.0 | 4.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,124.5 | 1,212.0 | 4.23× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,180.7 | 279.1 | 4.23× faster |
| Output reuse: std | 512 × 3, float64 | 29,640.2 | 7,003.5 | 4.23× faster |
| 3D vector addition | indexed row, tuple as right operand | 917.7 | 216.8 | 4.23× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,151.0 | 3,106.5 | 4.23× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,282.0 | 3,132.0 | 4.24× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,202.0 | 518.5 | 4.25× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,178.7 | 277.0 | 4.26× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,567.0 | 603.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,410.5 | 566.0 | 4.26× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,805.2 | 657.4 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,385.5 | 559.0 | 4.27× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 927.9 | 217.1 | 4.27× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 939.9 | 219.9 | 4.27× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 904.5 | 211.6 | 4.27× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,243.0 | 524.5 | 4.28× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,333.0 | 545.5 | 4.28× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,787.0 | 1,583.5 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,582.5 | 602.5 | 4.29× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,330.0 | 310.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,310.0 | 537.5 | 4.30× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,465.0 | 573.5 | 4.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,493.5 | 580.0 | 4.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,790.5 | 1,579.5 | 4.30× faster |
| identity | 32 × 32 | 1,946.8 | 452.5 | 4.30× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,319.5 | 539.0 | 4.30× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,999.5 | 696.9 | 4.30× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,443.5 | 567.5 | 4.31× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 764.5 | 177.5 | 4.31× faster |
| full | 3 elements | 731.8 | 169.9 | 4.31× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,458.0 | 570.5 | 4.31× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,336.0 | 310.0 | 4.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,684.0 | 853.5 | 4.32× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,445.5 | 566.5 | 4.32× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,485.0 | 575.0 | 4.32× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,422.0 | 560.0 | 4.33× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,481.4 | 1,951.0 | 4.35× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,239.0 | 514.5 | 4.35× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,318.2 | 532.5 | 4.35× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,324.0 | 530.0 | 4.38× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,848.8 | 420.6 | 4.40× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,753.3 | 398.6 | 4.40× faster |
| repeat | 3 elements | 867.3 | 197.1 | 4.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,045.5 | 1,373.0 | 4.40× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,427.0 | 551.0 | 4.40× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,863.1 | 422.8 | 4.41× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,397.5 | 544.0 | 4.41× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,408.0 | 543.5 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,280.0 | 514.5 | 4.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.5 | 1,038.0 | 4.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,838.5 | 865.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,349.5 | 529.0 | 4.44× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,297.5 | 292.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,542.5 | 571.5 | 4.45× faster |
| Array method: any | 1,024 elements | 1,448.2 | 325.5 | 4.45× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,234.0 | 502.0 | 4.45× faster |
| meshgrid | two 32-element vectors | 12,433.9 | 2,793.2 | 4.45× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,414.0 | 542.0 | 4.45× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,279.0 | 286.0 | 4.47× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,309.5 | 516.0 | 4.48× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,150.0 | 2,714.3 | 4.48× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,274.5 | 283.1 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,237.0 | 496.5 | 4.51× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,591.0 | 575.0 | 4.51× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,162.0 | 479.5 | 4.51× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,299.0 | 509.5 | 4.51× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,563.5 | 568.0 | 4.51× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,000.0 | 5,977.5 | 4.52× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,279.5 | 504.5 | 4.52× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,490.5 | 551.0 | 4.52× faster |
| broadcast to | 1,024 elements | 2,119.0 | 468.5 | 4.52× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,872.4 | 634.3 | 4.53× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,762.0 | 1,051.5 | 4.53× faster |
| Output reuse: var | 512 × 3, float64 | 28,674.3 | 6,329.3 | 4.53× faster |
| broadcast to | 3 elements | 2,114.3 | 466.6 | 4.53× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,563.5 | 565.0 | 4.54× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,879.0 | 634.5 | 4.54× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,286.5 | 283.5 | 4.54× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,682.5 | 1,252.0 | 4.54× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,590.0 | 570.5 | 4.54× faster |
| interp | 1,024 elements | 7,311.9 | 1,610.5 | 4.54× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 1,608.0 | 353.7 | 4.55× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,524.0 | 555.0 | 4.55× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,843.0 | 625.0 | 4.55× faster |
| broadcast shapes | 3 elements | 1,256.9 | 276.2 | 4.55× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 913.0 | 200.5 | 4.55× faster |
| matmul | 3 elements | 745.5 | 163.7 | 4.55× faster |
| broadcast shapes | 1,024 elements | 1,260.3 | 276.7 | 4.55× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,260.0 | 495.5 | 4.56× faster |
| round | 3 elements | 1,073.0 | 235.1 | 4.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,570.0 | 563.0 | 4.56× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,252.0 | 493.0 | 4.57× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,469.0 | 6,011.5 | 4.57× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 652.4 | 142.7 | 4.57× faster |
| where | 3 elements | 785.3 | 171.7 | 4.57× faster |
| interp.unordered | 1,024 elements | 61,761.4 | 13,481.4 | 4.58× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,482.0 | 541.5 | 4.58× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,445.0 | 533.0 | 4.59× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,440.5 | 532.0 | 4.59× faster |
| Output reuse: round | 8 × 3, float64 | 1,664.1 | 362.4 | 4.59× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,481.6 | 753.6 | 4.62× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,221.0 | 480.5 | 4.62× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,905.9 | 628.1 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,310.5 | 497.5 | 4.64× faster |
| 2D vector addition | existing row, tuple as left operand | 670.7 | 144.3 | 4.65× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,240.5 | 482.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,623.0 | 564.0 | 4.65× faster |
| vecdot | 3 elements | 734.9 | 157.5 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,177.0 | 466.5 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,494.5 | 534.5 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,544.0 | 544.5 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,126.0 | 241.0 | 4.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 888.0 | 190.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,193.5 | 469.0 | 4.68× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,282.0 | 1,128.5 | 4.68× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,406.0 | 513.5 | 4.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,386.5 | 722.7 | 4.69× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 673.2 | 143.3 | 4.70× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,447.6 | 733.4 | 4.70× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,481.5 | 1,165.5 | 4.70× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,543.0 | 540.5 | 4.70× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,255.5 | 479.0 | 4.71× faster |
| 2D vector subtraction | existing row, tuple as right operand | 666.3 | 141.5 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,530.0 | 536.5 | 4.72× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,551.5 | 540.5 | 4.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,957.0 | 837.5 | 4.72× faster |
| 2D vector addition | existing row, tuple as right operand | 670.3 | 141.8 | 4.73× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,362.0 | 499.5 | 4.73× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,414.0 | 509.5 | 4.74× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,541.0 | 1,380.0 | 4.74× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 903.0 | 190.5 | 4.74× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,511.5 | 528.5 | 4.75× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,820.0 | 6,064.5 | 4.75× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 906.0 | 190.5 | 4.76× faster |
| Output reuse: stack | 512 × 3, float64 | 7,030.6 | 1,477.8 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,524.5 | 1,161.0 | 4.76× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 685.4 | 144.0 | 4.76× faster |
| 2D vector subtraction | existing row, tuple as left operand | 683.3 | 143.5 | 4.76× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,933.0 | 6,066.0 | 4.77× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 671.3 | 140.5 | 4.78× faster |
| 3D vector subtraction | existing row, tuple as left operand | 701.1 | 146.5 | 4.79× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,153.5 | 241.0 | 4.79× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,544.0 | 531.0 | 4.79× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,890.5 | 1,227.5 | 4.80× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,636.9 | 549.2 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,510.0 | 522.5 | 4.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,872.0 | 806.0 | 4.80× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,530.0 | 526.0 | 4.81× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,675.5 | 555.5 | 4.82× faster |
| array | 1,024 elements | 29,617.7 | 6,146.0 | 4.82× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,325.5 | 482.5 | 4.82× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,811.5 | 1,205.5 | 4.82× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,731.0 | 566.5 | 4.82× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,490.5 | 516.5 | 4.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,654.5 | 1,379.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,603.5 | 539.5 | 4.83× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 655.4 | 135.8 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,533.5 | 524.5 | 4.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,161.0 | 240.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,643.0 | 1,166.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,710.5 | 1,179.0 | 4.84× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,160.5 | 239.5 | 4.85× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,605.1 | 537.1 | 4.85× faster |
| 3D vector addition | existing row, tuple as left operand | 705.8 | 145.5 | 4.85× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,546.0 | 523.5 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,498.5 | 1,130.5 | 4.86× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,129.5 | 232.0 | 4.87× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 989.0 | 203.0 | 4.87× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,570.5 | 527.5 | 4.87× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,121.0 | 230.0 | 4.87× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,405.1 | 1,929.5 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,585.5 | 530.0 | 4.88× faster |
| unique: return index | 512 elements | 14,677.3 | 3,006.3 | 4.88× faster |
| Array protocol: repr | 1,024 int64 elements | 29,185.0 | 5,977.8 | 4.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,595.0 | 531.5 | 4.88× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,381.0 | 487.5 | 4.88× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,027.9 | 824.6 | 4.88× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 706.0 | 144.5 | 4.89× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,462.5 | 504.0 | 4.89× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,509.5 | 513.5 | 4.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,448.0 | 1,114.5 | 4.89× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,577.0 | 527.0 | 4.89× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,164.0 | 237.0 | 4.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,696.0 | 1,156.0 | 4.93× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,556.5 | 518.5 | 4.93× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,155.5 | 1,044.0 | 4.94× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,424.5 | 489.5 | 4.95× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,351.5 | 474.5 | 4.96× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,479.5 | 499.5 | 4.96× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,006.4 | 202.6 | 4.97× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,060.5 | 1,018.5 | 4.97× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 703.7 | 141.5 | 4.97× faster |
| integer operator.matmul | 3 elements, int64 | 712.8 | 143.3 | 4.97× faster |
| 3D vector subtraction | existing row, tuple as right operand | 700.6 | 140.8 | 4.98× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,563.5 | 515.0 | 4.98× faster |
| outer | 3 elements | 1,724.1 | 346.3 | 4.98× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,836.3 | 569.5 | 4.98× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,193.3 | 3,652.4 | 4.98× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,556.5 | 1,115.0 | 4.98× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,465.0 | 494.5 | 4.98× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,471.0 | 495.5 | 4.99× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,797.5 | 1,160.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,331.0 | 466.0 | 5.00× faster |
| 3D vector addition | existing row, tuple as right operand | 705.7 | 141.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,511.0 | 501.5 | 5.01× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 479.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,317.5 | 462.0 | 5.02× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,471.3 | 5,069.7 | 5.02× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 960.5 | 191.0 | 5.03× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,450.5 | 486.0 | 5.04× faster |
| Output reuse: greater equal | 512 × 3, float64 | 2,100.1 | 415.6 | 5.05× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,182.5 | 234.0 | 5.05× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,512.5 | 497.0 | 5.06× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,667.5 | 527.5 | 5.06× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,395.5 | 1,066.5 | 5.06× faster |
| Array method: sum | 3 elements | 533.4 | 105.2 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,614.0 | 1,104.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,818.5 | 1,138.5 | 5.11× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,270.5 | 248.5 | 5.11× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,863.5 | 4,862.5 | 5.11× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,656.8 | 1,105.3 | 5.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,553.0 | 497.5 | 5.13× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,576.9 | 695.1 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,486.5 | 481.0 | 5.17× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 1,833.8 | 354.7 | 5.17× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,239.5 | 4,685.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,532.0 | 488.5 | 5.18× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,337.0 | 450.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,158.5 | 992.5 | 5.20× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 498.5 | 5.22× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,462.0 | 472.0 | 5.22× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,257.5 | 241.0 | 5.22× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,994.5 | 1,148.5 | 5.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.5 | 230.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,588.0 | 1,070.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,911.0 | 940.0 | 5.22× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,805.0 | 1,110.0 | 5.23× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 717.4 | 136.9 | 5.24× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,697.0 | 514.5 | 5.24× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,469.5 | 471.0 | 5.24× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,239.5 | 427.0 | 5.24× faster |
| Output reuse: vecdot | 8 × 3, float64 | 2,009.5 | 383.0 | 5.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,382.0 | 453.5 | 5.25× faster |
| arctan2 | 1,024 elements | 16,628.9 | 3,144.6 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,709.0 | 510.0 | 5.31× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,330.0 | 438.0 | 5.32× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,973.5 | 1,872.1 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,573.5 | 483.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,585.5 | 1,047.5 | 5.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,628.5 | 868.0 | 5.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,762.0 | 891.0 | 5.34× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,033.1 | 754.4 | 5.35× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,264.5 | 423.5 | 5.35× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,358.5 | 441.0 | 5.35× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,523.5 | 469.5 | 5.37× faster |
| zeros like: dtype=bool | 8 elements | 1,058.1 | 196.5 | 5.38× faster |
| Arguments: std ddof | 512 × 3, float64 | 35,611.0 | 6,612.0 | 5.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,202.5 | 7,627.5 | 5.40× faster |
| sinh | 1,024 elements | 13,907.1 | 2,572.3 | 5.41× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,603.0 | 481.0 | 5.41× faster |
| zeros like: dtype=float | 8 elements | 1,065.4 | 196.5 | 5.42× faster |
| Array method: mean | 1,024 elements | 2,412.4 | 444.7 | 5.42× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,242.5 | 409.5 | 5.48× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,692.0 | 491.0 | 5.48× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,504.0 | 456.0 | 5.49× faster |
| Arguments: var correction | 512 × 3, float64 | 36,052.6 | 6,555.1 | 5.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,329.5 | 423.5 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,493.0 | 451.0 | 5.53× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,380.0 | 430.5 | 5.53× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,347.9 | 243.4 | 5.54× faster |
| split | 1,024 elements | 6,721.4 | 1,213.4 | 5.54× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,387.7 | 431.0 | 5.54× faster |
| searchsorted | 3 elements | 913.4 | 164.8 | 5.54× faster |
| array split | 1,024 elements | 6,209.6 | 1,120.2 | 5.54× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,518.0 | 454.0 | 5.55× faster |
| zeros like: dtype=bool | 512 elements | 1,124.4 | 202.0 | 5.57× faster |
| Output reuse: less equal | 512 × 3, float64 | 2,070.1 | 371.3 | 5.58× faster |
| zeros like: dtype=int | 8 elements | 1,051.1 | 188.0 | 5.59× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,504.5 | 447.5 | 5.60× faster |
| Output reuse: not equal | 512 × 3, float64 | 2,093.7 | 372.8 | 5.62× faster |
| argsort | 3 elements, non-monotonic | 1,131.8 | 201.4 | 5.62× faster |
| Array method: all | 3 elements | 995.6 | 176.8 | 5.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,959.0 | 879.0 | 5.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,862.0 | 861.5 | 5.64× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,913.2 | 866.7 | 5.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,758.0 | 835.0 | 5.70× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 2,037.6 | 357.0 | 5.71× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,793.5 | 7,147.0 | 5.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,344.5 | 409.0 | 5.73× faster |
| Output reuse: less | 512 × 3, float64 | 2,150.4 | 373.6 | 5.76× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,302.0 | 399.0 | 5.77× faster |
| Arguments: interp period | 8 elements | 9,271.0 | 1,605.8 | 5.77× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,635.4 | 3,919.5 | 5.78× faster |
| array split | 3 elements | 5,331.0 | 922.7 | 5.78× faster |
| zeros like: dtype=float | 512 elements | 1,273.4 | 220.4 | 5.78× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,363.5 | 409.0 | 5.78× faster |
| Arguments: empty like shape | 512 × 3, float64 | 1,508.5 | 260.7 | 5.79× faster |
| Arguments: std correction | 512 × 3, float64 | 39,101.7 | 6,755.7 | 5.79× faster |
| Output reuse: concatenate | 8 × 3, float64 | 2,199.8 | 378.5 | 5.81× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,084.8 | 3,627.1 | 5.81× faster |
| split | 3 elements | 5,954.7 | 1,022.9 | 5.82× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,391.0 | 409.0 | 5.85× faster |
| zeros like: dtype=int | 512 elements | 1,276.1 | 218.0 | 5.85× faster |
| around | 3 elements | 1,025.4 | 175.1 | 5.86× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,347.5 | 570.1 | 5.87× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,732.0 | 805.0 | 5.88× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,765.0 | 969.6 | 5.95× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,714.5 | 623.0 | 5.96× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,699.0 | 11,350.5 | 5.96× faster |
| meshgrid | two 3-element vectors | 11,243.2 | 1,884.6 | 5.97× faster |
| Arguments: var ddof | 512 × 3, float64 | 36,709.5 | 6,135.7 | 5.98× faster |
| interp.periodic | 3 elements | 9,081.7 | 1,515.7 | 5.99× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,975.9 | 495.8 | 6.00× faster |
| isclose | 1,024 elements | 17,057.5 | 2,821.5 | 6.05× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,210.6 | 859.4 | 6.06× faster |
| sum | 1,024 elements | 1,549.9 | 254.8 | 6.08× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,456.8 | 11,159.1 | 6.13× faster |
| Output reuse: greater | 512 × 3, float64 | 2,552.7 | 415.2 | 6.15× faster |
| 2D vector cross product | pre-existing rows | 445.8 | 72.3 | 6.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,087.5 | 4,224.5 | 6.18× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,838.5 | 620.0 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,014.5 | 806.0 | 6.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,224.5 | 4,205.5 | 6.24× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,538.8 | 405.6 | 6.26× faster |
| argmax | 3 elements | 954.7 | 152.5 | 6.26× faster |
| hstack | 3 elements | 1,191.9 | 190.3 | 6.26× faster |
| in-place left shift | 3 elements | 895.0 | 142.0 | 6.30× faster |
| inner | 3 elements | 739.5 | 117.3 | 6.30× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,198.3 | 661.9 | 6.34× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,616.9 | 568.8 | 6.36× faster |
| operator.matmul | 3 elements | 836.1 | 131.2 | 6.37× faster |
| Output reuse: positive | 512 × 3, float64 | 1,829.2 | 284.6 | 6.43× faster |
| Output reuse: take | 512 × 3, float64 | 3,569.5 | 553.5 | 6.45× faster |
| argmin | 3 elements | 966.2 | 149.6 | 6.46× faster |
| in-place bitwise or | 3 elements | 908.5 | 140.0 | 6.49× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,551.0 | 9,469.1 | 6.50× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,827.9 | 740.7 | 6.52× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,915.5 | 754.0 | 6.52× faster |
| in-place bitwise and | 3 elements | 908.5 | 139.0 | 6.54× faster |
| in-place bitwise xor | 3 elements | 920.0 | 140.5 | 6.55× faster |
| in-place right shift | 3 elements | 927.0 | 141.5 | 6.55× faster |
| ones like | 3 elements | 1,077.3 | 163.1 | 6.61× faster |
| Array method: mean | 3 elements | 1,994.3 | 301.7 | 6.61× faster |
| Output reuse: fmax | 512 × 3, float64 | 2,714.9 | 410.4 | 6.62× faster |
| Output reuse: fmin | 512 × 3, float64 | 2,797.5 | 419.6 | 6.67× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,738.9 | 5,505.4 | 6.67× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,264.5 | 933.2 | 6.71× faster |
| linspace | 1,024 elements | 5,068.3 | 752.5 | 6.74× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,310.0 | 342.7 | 6.74× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,750.4 | 9,274.4 | 6.77× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,789.0 | 560.0 | 6.77× faster |
| ptp | 3 elements | 2,062.0 | 304.7 | 6.77× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,257.4 | 1,361.2 | 6.80× faster |
| Output reuse: all | 512 × 3, float64 | 8,455.7 | 1,236.5 | 6.84× faster |
| zeros like | 1,024 elements | 1,224.6 | 178.5 | 6.86× faster |
| allclose | 1,024 elements | 19,352.2 | 2,776.7 | 6.97× faster |
| std | 1,024 elements | 10,944.4 | 1,565.3 | 6.99× faster |
| nansum | 1,024 elements, finite/NaN | 7,081.1 | 1,012.3 | 7.00× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 11,126.6 | 1,565.7 | 7.11× faster |
| isneginf | 3 elements | 1,209.1 | 169.3 | 7.14× faster |
| Output reuse: sum | 8 × 3, float64 | 1,886.1 | 264.0 | 7.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,266.0 | 316.5 | 7.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,356.0 | 329.0 | 7.16× faster |
| Arguments: unique options | 512 elements | 30,888.4 | 4,289.2 | 7.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,305.0 | 320.0 | 7.20× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,420.9 | 609.1 | 7.26× faster |
| tile | 1,024 elements | 3,067.5 | 422.6 | 7.26× faster |
| ravel multi index | 1,024 elements | 6,163.4 | 843.8 | 7.30× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,489.4 | 203.3 | 7.33× faster |
| linspace: dtype=int64 | 8 samples | 5,498.2 | 747.7 | 7.35× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,398.5 | 596.5 | 7.37× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,831.5 | 248.0 | 7.39× faster |
| random.uniform | 3 elements | 1,642.2 | 222.1 | 7.39× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 311.0 | 7.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,446.5 | 1,544.5 | 7.41× faster |
| Output reuse: prod | 8 × 3, float64 | 1,808.7 | 243.5 | 7.43× faster |
| ones | 3 elements | 791.2 | 106.2 | 7.45× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,630.0 | 351.0 | 7.49× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,556.0 | 338.0 | 7.56× faster |
| clip | 3 elements | 1,709.1 | 225.1 | 7.59× faster |
| cumsum | 3 elements | 1,401.1 | 184.2 | 7.61× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,550.0 | 334.0 | 7.63× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,766.6 | 230.7 | 7.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,984.0 | 386.0 | 7.73× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,385.1 | 564.4 | 7.77× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,977.0 | 1,660.4 | 7.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,548.5 | 1,988.5 | 7.82× faster |
| diagflat | 32 elements | 4,175.4 | 532.7 | 7.84× faster |
| dot | 3 elements | 536.2 | 68.4 | 7.84× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,307.0 | 292.5 | 7.89× faster |
| 3D vector dot product | pre-existing rows | 534.9 | 67.7 | 7.90× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,802.5 | 228.1 | 7.90× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,544.7 | 3,986.5 | 7.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,710.4 | 594.9 | 7.92× faster |
| Output reuse: amin | 8 × 3, float64 | 2,120.5 | 265.7 | 7.98× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,223.5 | 278.0 | 8.00× faster |
| 2D vector dot product | pre-existing rows | 535.2 | 66.8 | 8.01× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,449.0 | 305.5 | 8.02× faster |
| Output reuse: all | 8 × 3, float64 | 1,941.0 | 241.5 | 8.04× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,558.0 | 318.0 | 8.04× faster |
| Output reuse: amin | 512 × 3, float64 | 18,864.1 | 2,344.1 | 8.05× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,272.5 | 282.0 | 8.06× faster |
| Output reuse: amax | 8 × 3, float64 | 2,127.7 | 262.7 | 8.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,275.0 | 1,879.0 | 8.13× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,005.5 | 3,307.5 | 8.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,464.0 | 301.5 | 8.17× faster |
| unique: return index | 8 elements | 4,513.2 | 552.1 | 8.17× faster |
| indices | 2 × 2 | 2,570.4 | 313.4 | 8.20× faster |
| mean | 1,024 elements | 2,686.2 | 327.0 | 8.21× faster |
| zeros like | 3 elements | 956.2 | 116.4 | 8.21× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,559.2 | 189.2 | 8.24× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,094.6 | 2,430.8 | 8.27× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,959.2 | 598.3 | 8.29× faster |
| Output reuse: any | 8 × 3, float64 | 1,943.4 | 233.0 | 8.34× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,455.8 | 174.4 | 8.35× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,729.3 | 206.6 | 8.37× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,522.0 | 299.0 | 8.43× faster |
| any | 3 elements | 1,820.1 | 213.9 | 8.51× faster |
| Output reuse: amax | 512 × 3, float64 | 18,830.6 | 2,192.9 | 8.59× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,843.9 | 2,306.8 | 8.60× faster |
| diagflat | 3 elements | 3,737.7 | 434.3 | 8.61× faster |
| Output reuse: stack | 8 × 3, float64 | 5,983.6 | 689.8 | 8.67× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,935.7 | 566.5 | 8.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,536.5 | 287.0 | 8.84× faster |
| prod | 3 elements | 1,337.3 | 151.0 | 8.86× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,438.5 | 3,304.5 | 8.91× faster |
| 2D vector squared length | pre-existing rows | 587.5 | 65.8 | 8.93× faster |
| squared length | 3 elements | 587.7 | 65.7 | 8.95× faster |
| cumprod | 3 elements | 1,245.8 | 138.9 | 8.97× faster |
| 3D vector squared length | pre-existing rows | 589.9 | 65.5 | 9.01× faster |
| linalg.det | 3 × 3 | 2,347.9 | 259.7 | 9.04× faster |
| isposinf | 3 elements | 1,534.1 | 169.6 | 9.05× faster |
| determinant | 3 × 3 | 2,352.3 | 259.8 | 9.05× faster |
| linspace: dtype=float64 | 8 samples | 4,687.2 | 505.1 | 9.28× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,854.7 | 515.3 | 9.42× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,836.4 | 2,098.2 | 9.45× faster |
| linspace: dtype=bool | 8 samples | 5,075.1 | 536.5 | 9.46× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,878.4 | 610.3 | 9.63× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,013.0 | 2,282.3 | 9.65× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,372.8 | 2,204.4 | 9.70× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,061.4 | 6,488.5 | 9.72× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,452.5 | 2,206.4 | 9.72× faster |
| Output reuse: sum | 512 × 3, float64 | 17,659.6 | 1,813.0 | 9.74× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,743.6 | 178.0 | 9.80× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,591.4 | 162.4 | 9.80× faster |
| Output reuse: sin | 512 × 3, float64 | 27,446.6 | 2,779.7 | 9.87× faster |
| Output reuse: logical xor | 512 × 3, float64 | 4,277.9 | 426.8 | 10.02× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,679.2 | 6,439.4 | 10.04× faster |
| any | 1,024 elements | 2,143.9 | 213.1 | 10.06× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,387.8 | 1,025.1 | 10.13× faster |
| linspace: endpoint=False | 8 samples | 3,853.1 | 377.6 | 10.20× faster |
| Output reuse: right shift | 8 × 3, int64 | 1,849.4 | 177.5 | 10.42× faster |
| Output reuse: left shift | 8 × 3, int64 | 1,838.4 | 175.3 | 10.49× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,401.0 | 6,480.9 | 10.55× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,653.6 | 5,745.8 | 10.56× faster |
| linspace: retstep=True | 8 samples | 4,301.6 | 406.0 | 10.60× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,789.7 | 5,717.6 | 10.63× faster |
| amax | 3 elements | 1,197.6 | 111.9 | 10.70× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,877.5 | 268.3 | 10.72× faster |
| sum | 3 elements | 1,227.3 | 114.0 | 10.77× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,389.9 | 6,440.1 | 10.77× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,856.0 | 264.8 | 10.79× faster |
| amin | 3 elements | 1,208.1 | 112.0 | 10.79× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,729.8 | 345.6 | 10.79× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,644.5 | 5,701.8 | 10.81× faster |
| Output reuse: any | 512 × 3, float64 | 7,947.6 | 733.5 | 10.84× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,226.3 | 5,801.3 | 10.90× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,850.8 | 990.2 | 10.96× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,762.4 | 343.1 | 10.97× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,396.8 | 5,779.8 | 10.97× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,124.2 | 192.9 | 11.01× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,794.8 | 5,749.1 | 11.10× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,888.2 | 5,716.9 | 11.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,259.0 | 1,335.0 | 11.43× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,536.3 | 569.9 | 11.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,551.5 | 1,093.0 | 11.48× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,148.0 | 2,439.0 | 11.54× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,923.7 | 252.6 | 11.57× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,428.0 | 2,270.0 | 11.64× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,315.0 | 1,308.5 | 11.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,602.5 | 1,071.5 | 11.76× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,824.7 | 1,311.2 | 12.07× faster |
| Output reuse: isposinf | 8 × 3, float64 | 2,004.9 | 166.0 | 12.08× faster |
| mean | 3 elements | 2,286.5 | 186.0 | 12.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,535.0 | 1,015.0 | 12.35× faster |
| nansum | 3 elements, finite/NaN | 3,637.7 | 293.4 | 12.40× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,774.0 | 1,030.0 | 12.40× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 72,556.7 | 5,676.4 | 12.78× faster |
| distance | 3 elements | 1,519.7 | 118.2 | 12.86× faster |
| unique: axis=0, return counts | 512 × 2 | 196,560.7 | 15,218.4 | 12.92× faster |
| 3D vector distance | pre-existing rows | 1,527.2 | 118.0 | 12.94× faster |
| Output reuse: mean | 512 × 3, float64 | 23,505.7 | 1,811.8 | 12.97× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,704.5 | 1,055.0 | 12.99× faster |
| 2D vector distance | pre-existing rows | 1,517.7 | 116.3 | 13.05× faster |
| 3D vector length (norm) | pre-existing rows | 1,056.9 | 80.4 | 13.15× faster |
| all | 3 elements | 1,662.4 | 126.4 | 13.15× faster |
| 2D vector length (norm) | pre-existing rows | 1,049.8 | 79.6 | 13.19× faster |
| argwhere | 3 elements | 1,941.6 | 146.7 | 13.24× faster |
| roll | 1,024 elements | 6,960.1 | 524.4 | 13.27× faster |
| linalg.norm | 3 elements | 1,066.4 | 80.1 | 13.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,653.0 | 1,023.5 | 13.34× faster |
| 3D vector squared distance | pre-existing rows | 987.5 | 73.4 | 13.45× faster |
| squared distance | 3 elements | 988.3 | 73.2 | 13.50× faster |
| tile | 3 elements | 2,582.8 | 191.1 | 13.52× faster |
| 2D vector squared distance | pre-existing rows | 981.6 | 72.0 | 13.63× faster |
| unique: axis=0, return index | 512 × 2 | 204,819.3 | 14,967.6 | 13.68× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,522.0 | 979.5 | 13.81× faster |
| random.seed | seed value | 1,373.4 | 99.3 | 13.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,650.0 | 976.0 | 13.99× faster |
| normalize | 3 elements | 1,711.1 | 121.6 | 14.07× faster |
| unravel index | 1,024 elements | 15,451.5 | 1,077.3 | 14.34× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,010.0 | 1,046.0 | 14.35× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,293.5 | 1,064.0 | 14.37× faster |
| linspace | 3 elements | 3,942.6 | 273.4 | 14.42× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 227,454.8 | 15,478.1 | 14.70× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 314,124.7 | 21,358.6 | 14.71× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,479.3 | 167.6 | 14.79× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,970.5 | 335.5 | 14.82× faster |
| 2D vector normalization | pre-existing rows | 1,789.5 | 117.1 | 15.28× faster |
| Output reuse: mean | 8 × 3, float64 | 4,094.8 | 267.9 | 15.28× faster |
| 3D vector normalization | pre-existing rows | 1,815.2 | 118.1 | 15.37× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,249.5 | 786.5 | 15.57× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,040.5 | 770.0 | 15.64× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,697.0 | 299.5 | 15.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,879.5 | 750.5 | 15.83× faster |
| random.randint | 3 elements | 4,449.4 | 275.0 | 16.18× faster |
| Output reuse: var | 8 × 3, float64 | 9,820.2 | 584.2 | 16.81× faster |
| Output reuse: logical and | 512 × 3, float64 | 8,010.5 | 472.2 | 16.96× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,020.5 | 708.0 | 16.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,966.0 | 760.0 | 17.06× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,201.5 | 186.9 | 17.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,987.5 | 758.0 | 17.13× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,371.9 | 830.9 | 17.30× faster |
| Output reuse: std | 8 × 3, float64 | 10,421.0 | 601.5 | 17.33× faster |
| roll | 3 elements | 6,366.4 | 366.2 | 17.39× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,744.4 | 3,529.2 | 17.50× faster |
| Output reuse: take | 8 × 3, float64 | 3,529.1 | 200.3 | 17.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,828.5 | 724.5 | 17.71× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,612.8 | 3,472.5 | 17.74× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,087.7 | 3,460.6 | 17.94× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,748.6 | 3,437.0 | 17.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,970.5 | 711.0 | 18.24× faster |
| unique: return counts | 8 elements | 9,053.2 | 492.4 | 18.39× faster |
| nanmin | 3 elements, finite/NaN | 2,496.3 | 135.6 | 18.41× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,813.9 | 259.8 | 18.53× faster |
| Arguments: unique equal nan | 8 elements | 8,544.1 | 454.6 | 18.79× faster |
| nanmax | 3 elements, finite/NaN | 2,559.6 | 135.5 | 18.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,894.0 | 520.5 | 20.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,573.0 | 542.0 | 21.35× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,113.9 | 2,724.9 | 21.69× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,577.8 | 797.4 | 22.04× faster |
| Arguments: var correction | 8 × 3, float64 | 9,813.5 | 441.0 | 22.25× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 4,432.7 | 198.8 | 22.30× faster |
| Array protocol: contains | 3 int64 elements | 1,497.3 | 66.4 | 22.55× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,997.8 | 440.1 | 22.72× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,873.5 | 472.5 | 23.01× faster |
| Arguments: unique options | 8 elements | 18,075.2 | 776.7 | 23.27× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,556.0 | 494.5 | 23.37× faster |
| Arguments: std correction | 8 × 3, float64 | 10,398.4 | 433.6 | 23.98× faster |
| Output reuse: prod | 512 × 3, float64 | 20,904.0 | 867.1 | 24.11× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,395.1 | 427.3 | 24.33× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,158.5 | 483.5 | 25.15× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,317.0 | 487.5 | 25.27× faster |
| isclose | 3 elements | 13,363.3 | 501.2 | 26.66× faster |
| unique | 3 elements | 7,287.0 | 271.6 | 26.83× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,806.0 | 497.0 | 27.78× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,704.5 | 490.5 | 27.94× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,334.6 | 2,019.7 | 28.88× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,249.8 | 1,974.5 | 29.50× faster |
| std | 3 elements | 9,267.8 | 299.5 | 30.94× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,399.7 | 1,911.8 | 31.07× faster |
| Output reuse: logical or | 512 × 3, float64 | 6,715.7 | 211.8 | 31.71× faster |
| allclose | 3 elements | 15,263.4 | 349.5 | 43.67× faster |
| unique: axis=0, return index | 8 × 2 | 31,759.6 | 674.6 | 47.08× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,803.7 | 861.5 | 48.52× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 49,930.1 | 912.2 | 54.74× faster |
| unique: axis=0, return counts | 8 × 2 | 39,040.1 | 712.9 | 54.76× faster |
| cross | 3 elements | 14,475.6 | 125.7 | 115.16× faster |
| 3D vector cross product | pre-existing rows | 14,551.9 | 125.2 | 116.23× faster |
| Array protocol: repr | 3 int64 elements | 19,099.1 | 100.0 | 190.99× faster |
| coplanar | 4 points | 20,759.5 | 67.2 | 308.92× faster |
| coplanar | 1,024 points | 1,088,372.9 | 1,696.3 | 641.62× faster |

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

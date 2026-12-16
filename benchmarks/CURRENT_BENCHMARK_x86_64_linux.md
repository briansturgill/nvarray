# nvarray full benchmark (x86_64, linux)

**2026-12-16 01:51 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1970/1997**
Median nvarray vs NumPy: **2.69× faster** · Average nvarray vs NumPy: **4.70× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,397.8 | 1,615.8 | 1.16× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 499.8 | 558.6 | 1.12× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,409.9 | 1,571.1 | 1.11× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,146.1 | 2,380.2 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,162.0 | 28,638.5 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 26,490.5 | 28,868.5 | 1.09× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 518.6 | 563.9 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,048.0 | 29,276.0 | 1.08× slower |
| vecdot **NumPy wins** | 1,024 elements | 798.1 | 855.8 | 1.07× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,913.0 | 21,272.5 | 1.07× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,695.5 | 21,017.0 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,807.0 | 18,919.5 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,953.0 | 18,933.0 | 1.05× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,463.0 | 28,874.0 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 82.3 | 86.2 | 1.05× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,635.0 | 18,460.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 82.6 | 86.2 | 1.04× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 519.8 | 542.4 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 85.0 | 86.9 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 85.1 | 86.6 | 1.02× slower |
| Output reuse: arcsin **NumPy wins** | 8 × 3, float64 | 529.9 | 539.2 | 1.02× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 617.7 | 628.4 | 1.02× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 619.0 | 627.8 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,259.5 | 18,432.0 | 1.01× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,343.5 | 18,456.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 47.1 | 47.2 | 1.00× slower |
| Output reuse: log2 **NumPy wins** | 8 × 3, float64 | 541.4 | 542.1 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 47.4 | 47.3 | 1.00× faster |
| divmod | 1,024 elements | 10,210.5 | 10,154.9 | 1.01× faster |
| Arguments: bincount weights | 512 elements | 1,045.9 | 1,034.5 | 1.01× faster |
| linalg.norm | 1,024 elements | 1,162.7 | 1,147.6 | 1.01× faster |
| Output reuse: log1p | 8 × 3, float64 | 565.4 | 557.9 | 1.01× faster |
| pow | 1,024 elements | 16,903.8 | 16,671.8 | 1.01× faster |
| power | 1,024 elements | 16,944.3 | 16,684.8 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,639.0 | 22,175.6 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 25,124.1 | 24,551.4 | 1.02× faster |
| minimum | 1,024 elements | 735.6 | 717.7 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,229.0 | 27,531.5 | 1.03× faster |
| Output reuse: expm1 | 8 × 3, float64 | 555.3 | 540.6 | 1.03× faster |
| Output reuse: trunc | 512 × 3, float64 | 764.5 | 739.9 | 1.03× faster |
| integer mod | 1,024 elements, int64 | 8,403.5 | 8,121.7 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 215.8 | 208.1 | 1.04× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,036.5 | 3,886.0 | 1.04× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,434.1 | 8,114.7 | 1.04× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,875.2 | 3,722.8 | 1.04× faster |
| integer remainder | 1,024 elements, int64 | 8,455.0 | 8,119.3 | 1.04× faster |
| power | 3 elements | 420.0 | 403.1 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 69,831.3 | 66,812.4 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,287.0 | 59,477.8 | 1.05× faster |
| pow | 3 elements | 420.0 | 399.9 | 1.05× faster |
| fmin.different | 1,024 elements | 707.3 | 672.8 | 1.05× faster |
| unique | 1,024 elements | 10,163.2 | 9,554.6 | 1.06× faster |
| fmin | 1,024 elements | 759.2 | 713.0 | 1.06× faster |
| trunc | 1,024 elements | 640.0 | 601.0 | 1.06× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,259.8 | 2,118.5 | 1.07× faster |
| integer operator.absolute | 1,024 elements, int64 | 663.3 | 621.2 | 1.07× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,462.0 | 20,005.0 | 1.07× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,554.6 | 16,276.6 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,332.0 | 7,700.0 | 1.08× faster |
| in-place mod | 1,024 elements | 9,091.0 | 8,399.5 | 1.08× faster |
| Array method: tolist | 1,024 elements | 13,869.2 | 12,761.9 | 1.09× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,305.0 | 7,625.5 | 1.09× faster |
| Array method: tolist | 3 elements | 124.6 | 113.9 | 1.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,655.0 | 1,510.5 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,730.6 | 2,492.0 | 1.10× faster |
| normalize | 1,024 elements | 2,768.8 | 2,523.6 | 1.10× faster |
| Output reuse: log10 | 8 × 3, float64 | 595.6 | 539.8 | 1.10× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 882.0 | 793.5 | 1.11× faster |
| Array method: transpose | 3 elements | 237.1 | 212.5 | 1.12× faster |
| square | 1,024 elements | 622.8 | 558.0 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.7 | 128.3 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 284.4 | 253.4 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 866.5 | 771.0 | 1.12× faster |
| Arguments: array copy | 512 × 3, float64 | 139.0 | 122.7 | 1.13× faster |
| around.decimals | 1,024 elements | 3,587.6 | 3,157.0 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.5 | 120.9 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 122.9 | 1.14× faster |
| mod | 1,024 elements | 8,093.9 | 7,102.1 | 1.14× faster |
| floor divide | 1,024 elements | 9,019.1 | 7,911.9 | 1.14× faster |
| remainder | 1,024 elements | 8,081.5 | 7,085.0 | 1.14× faster |
| remainder | 3 elements | 390.4 | 342.2 | 1.14× faster |
| mod | 3 elements | 389.4 | 340.0 | 1.15× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,200.0 | 7,151.5 | 1.15× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,057.5 | 3,538.5 | 1.15× faster |
| fmax | 1,024 elements | 725.2 | 632.1 | 1.15× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,004.5 | 3,478.5 | 1.15× faster |
| Output reuse: isnan | 512 × 3, float64 | 642.0 | 557.1 | 1.15× faster |
| Array method: transpose | 1,024 elements | 240.4 | 207.1 | 1.16× faster |
| round.decimals | 1,024 elements | 3,642.7 | 3,115.3 | 1.17× faster |
| logical and | 1,024 elements | 1,627.6 | 1,390.9 | 1.17× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.8 | 120.1 | 1.17× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 782.5 | 666.1 | 1.17× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,586.4 | 1,349.9 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 177.4 | 150.7 | 1.18× faster |
| Output reuse: degrees | 8 × 3, float64 | 404.5 | 343.2 | 1.18× faster |
| floor divide | 3 elements | 399.6 | 338.3 | 1.18× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,166.5 | 5,215.5 | 1.18× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,389.9 | 1,163.2 | 1.19× faster |
| trunc | 3 elements | 380.4 | 317.1 | 1.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,255.0 | 3,533.5 | 1.20× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,483.5 | 3,723.0 | 1.20× faster |
| Output reuse: trunc | 8 × 3, float64 | 391.7 | 324.6 | 1.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,792.0 | 7,277.5 | 1.21× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,235.5 | 3,494.0 | 1.21× faster |
| Array method: astype | 1,024 elements | 782.7 | 645.4 | 1.21× faster |
| Array method: tobytes | 3 elements | 107.4 | 88.3 | 1.22× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,177.0 | 5,060.5 | 1.22× faster |
| integer minimum | 1,024 elements, int64 | 641.8 | 522.8 | 1.23× faster |
| isnan | 1,024 elements | 565.9 | 460.5 | 1.23× faster |
| square | 3 elements | 375.8 | 305.4 | 1.23× faster |
| integer maximum | 1,024 elements, int64 | 658.1 | 534.6 | 1.23× faster |
| logical xor | 1,024 elements | 1,621.2 | 1,306.4 | 1.24× faster |
| Output reuse: signbit | 512 × 3, float64 | 607.8 | 489.1 | 1.24× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,049.3 | 840.4 | 1.25× faster |
| Output reuse: square | 8 × 3, float64 | 390.0 | 310.0 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,146.6 | 2,492.1 | 1.26× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 519.7 | 410.0 | 1.27× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,342.8 | 1,058.9 | 1.27× faster |
| Output reuse: negative | 512 × 3, float64 | 698.3 | 549.8 | 1.27× faster |
| Output reuse: rint | 512 × 3, float64 | 743.8 | 584.6 | 1.27× faster |
| signbit | 1,024 elements | 538.1 | 422.1 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,411.8 | 45,779.8 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,247.4 | 51,112.6 | 1.28× faster |
| Output reuse: sign | 512 × 3, float64 | 1,620.4 | 1,268.4 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,560.1 | 9,822.6 | 1.28× faster |
| bitwise and | 1,024 elements | 691.2 | 540.4 | 1.28× faster |
| Output reuse: square | 512 × 3, float64 | 746.5 | 583.5 | 1.28× faster |
| Output reuse: ceil | 512 × 3, float64 | 759.7 | 593.0 | 1.28× faster |
| count nonzero | 1,024 elements | 780.9 | 608.9 | 1.28× faster |
| Arguments: astype dtype | 8 × 3, float64 | 348.8 | 271.2 | 1.29× faster |
| maximum | 1,024 elements | 739.0 | 573.4 | 1.29× faster |
| logical not | 1,024 elements | 1,089.7 | 841.4 | 1.30× faster |
| Output reuse: floor | 512 × 3, float64 | 764.0 | 589.9 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,700.5 | 9,754.7 | 1.30× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 923.0 | 708.5 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,624.6 | 9,651.1 | 1.31× faster |
| Output reuse: sinh | 8 × 3, float64 | 709.5 | 542.1 | 1.31× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,259.9 | 950.2 | 1.33× faster |
| divide | 1,024 elements | 958.3 | 720.4 | 1.33× faster |
| Output reuse: round | 512 × 3, float64 | 1,404.8 | 1,054.0 | 1.33× faster |
| rint | 1,024 elements | 624.2 | 468.1 | 1.33× faster |
| Array method: reshape | 1,024 elements | 208.5 | 155.3 | 1.34× faster |
| true divide | 1,024 elements | 966.0 | 718.0 | 1.35× faster |
| Output reuse: divide | 512 × 3, float64 | 1,455.6 | 1,077.0 | 1.35× faster |
| isfinite | 1,024 elements | 603.7 | 446.6 | 1.35× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 917.0 | 676.5 | 1.36× faster |
| Output reuse: arccos | 8 × 3, float64 | 529.5 | 388.9 | 1.36× faster |
| integer negative | 1,024 elements, int64 | 526.3 | 386.4 | 1.36× faster |
| flip | 3 elements | 409.6 | 300.0 | 1.37× faster |
| sqrt | 1,024 elements | 1,180.2 | 858.3 | 1.38× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 514.8 | 374.2 | 1.38× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 739.6 | 536.0 | 1.38× faster |
| Arguments: astype copy | 512 × 3, float64 | 161.1 | 116.6 | 1.38× faster |
| Arguments: astype copy | 8 × 3, float64 | 162.8 | 117.7 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,634.0 | 1,177.5 | 1.39× faster |
| squeeze | 1 × 3 | 278.9 | 200.7 | 1.39× faster |
| Output reuse: cos | 8 × 3, float64 | 531.9 | 382.5 | 1.39× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 965.5 | 694.0 | 1.39× faster |
| integer multiply | 1,024 elements, int64 | 748.6 | 536.4 | 1.40× faster |
| hypot | 1,024 elements | 9,151.0 | 6,527.3 | 1.40× faster |
| integer floor divide | 1,024 elements, int64 | 8,333.7 | 5,942.8 | 1.40× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,537.6 | 1,804.4 | 1.41× faster |
| operator.floordiv | 1,024 elements | 8,344.2 | 5,932.9 | 1.41× faster |
| add | 1,024 elements | 791.7 | 559.3 | 1.42× faster |
| sign | 1,024 elements | 1,215.3 | 853.2 | 1.42× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,011.0 | 709.5 | 1.42× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,998.5 | 3,499.0 | 1.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,023.0 | 3,512.0 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,064.0 | 14,720.0 | 1.43× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,271.3 | 888.1 | 1.43× faster |
| Output reuse: tan | 8 × 3, float64 | 549.0 | 383.2 | 1.43× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,532.8 | 1,069.5 | 1.43× faster |
| float64 | scalar 1,024 | 132.1 | 91.8 | 1.44× faster |
| Output reuse: power | 8 × 3, float64 | 1,043.5 | 723.9 | 1.44× faster |
| float64 | scalar 3 | 132.3 | 91.7 | 1.44× faster |
| Array method: ravel | 3 elements | 140.4 | 97.3 | 1.44× faster |
| integer subtract | 1,024 elements, int64 | 635.8 | 440.3 | 1.44× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,653.0 | 3,907.5 | 1.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,931.5 | 14,468.0 | 1.45× faster |
| Output reuse: sin | 8 × 3, float64 | 549.3 | 379.6 | 1.45× faster |
| Array method: prod | 1,024 elements | 1,736.2 | 1,198.5 | 1.45× faster |
| integer add | 1,024 elements, int64 | 643.1 | 443.7 | 1.45× faster |
| floor | 1,024 elements | 613.6 | 423.0 | 1.45× faster |
| flip | 1,024 elements | 409.7 | 282.3 | 1.45× faster |
| Array method: ravel | 1,024 elements | 141.4 | 97.3 | 1.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,203.0 | 2,884.0 | 1.46× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,090.5 | 745.5 | 1.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,720.5 | 3,902.5 | 1.47× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,615.0 | 1,100.0 | 1.47× faster |
| sqrt out | 512 elements | 775.4 | 527.6 | 1.47× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,022.4 | 694.4 | 1.47× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,279.5 | 866.0 | 1.48× faster |
| atleast 1d | 1,024 elements | 242.9 | 164.4 | 1.48× faster |
| atleast 1d | 3 elements | 243.2 | 164.4 | 1.48× faster |
| ceil | 1,024 elements | 624.7 | 422.1 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,750.5 | 3,209.0 | 1.48× faster |
| negative | 1,024 elements | 566.4 | 382.5 | 1.48× faster |
| iterable | 3 elements | 125.0 | 84.3 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,745.5 | 3,194.5 | 1.49× faster |
| frombuffer.writable | 1,024 elements | 248.1 | 166.5 | 1.49× faster |
| frombuffer.writable | 3 elements | 246.6 | 165.3 | 1.49× faster |
| fromiter | 1,024 elements | 19,810.0 | 13,276.9 | 1.49× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,894.7 | 17,329.5 | 1.49× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,232.0 | 2,831.0 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,316.0 | 3,549.9 | 1.50× faster |
| integer operator.multiply | 1,024 elements, int64 | 789.0 | 526.7 | 1.50× faster |
| iterable | 1,024 elements | 124.5 | 83.1 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,585.0 | 1,054.5 | 1.50× faster |
| Output reuse: floor divide | 8 × 3, float64 | 859.7 | 571.1 | 1.51× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,308.0 | 14,154.0 | 1.51× faster |
| Array method: reshape | 3 elements | 208.3 | 138.3 | 1.51× faster |
| Arguments: fromiter count | 512 Python integers | 10,340.4 | 6,863.1 | 1.51× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,001.5 | 17,248.0 | 1.51× faster |
| integer operator.negative | 1,024 elements, int64 | 572.4 | 379.4 | 1.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,820.0 | 3,194.5 | 1.51× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,794.6 | 2,513.7 | 1.51× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,231.4 | 17,374.5 | 1.51× faster |
| zeros | 1,024 elements | 285.6 | 188.7 | 1.51× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,024.8 | 3,311.9 | 1.52× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,642.5 | 1,081.5 | 1.52× faster |
| integer true divide | 1,024 elements, int64 | 2,361.4 | 1,553.9 | 1.52× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,401.0 | 921.5 | 1.52× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,246.0 | 3,450.0 | 1.52× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,134.7 | 745.1 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,964.5 | 13,740.5 | 1.53× faster |
| integer divide | 1,024 elements, int64 | 2,373.3 | 1,554.1 | 1.53× faster |
| concatenate | 3 elements | 577.8 | 378.3 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,273.5 | 5,416.0 | 1.53× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,494.5 | 978.0 | 1.53× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,512.5 | 986.5 | 1.53× faster |
| Arguments: take clip | 8 × 3, float64 | 1,044.6 | 678.4 | 1.54× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,198.5 | 5,316.0 | 1.54× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,264.4 | 2,115.9 | 1.54× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,827.5 | 1,183.0 | 1.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,862.5 | 2,499.0 | 1.55× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,706.5 | 1,104.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,888.5 | 3,157.0 | 1.55× faster |
| frombuffer | 3 elements | 252.0 | 162.6 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,456.5 | 939.5 | 1.55× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,695.5 | 1,092.5 | 1.55× faster |
| concatenate | 1,024 elements | 1,047.5 | 674.9 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,978.5 | 2,557.5 | 1.56× faster |
| multiply | 1,024 elements | 795.9 | 511.2 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 472.6 | 303.3 | 1.56× faster |
| Output reuse: remainder | 8 × 3, float64 | 835.9 | 529.9 | 1.58× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,433.9 | 1,542.8 | 1.58× faster |
| where | 1,024 elements | 1,711.5 | 1,084.2 | 1.58× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,488.5 | 2,839.5 | 1.58× faster |
| abs | 1,024 elements | 600.5 | 379.5 | 1.58× faster |
| Arguments: transpose axes | 8 × 3, float64 | 472.7 | 298.7 | 1.58× faster |
| Output reuse: logical not | 8 × 3, float64 | 401.8 | 253.7 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,939.0 | 2,487.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,466.0 | 925.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,524.5 | 3,474.0 | 1.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,459.0 | 2,174.0 | 1.59× faster |
| equal | 1,024 elements | 551.2 | 346.4 | 1.59× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,712.4 | 2,331.8 | 1.59× faster |
| Output reuse: invert | 512 × 3, int64 | 706.2 | 442.8 | 1.59× faster |
| less equal | 1,024 elements | 552.8 | 346.6 | 1.59× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,049.3 | 656.6 | 1.60× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,547.0 | 966.0 | 1.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,665.5 | 3,536.5 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,481.5 | 924.5 | 1.60× faster |
| Arguments: fromiter count | 8 Python integers | 692.7 | 431.1 | 1.61× faster |
| Output reuse: abs | 512 × 3, float64 | 788.1 | 490.2 | 1.61× faster |
| nvarray | 3 elements | 170.0 | 105.7 | 1.61× faster |
| empty | 3 elements | 167.4 | 104.0 | 1.61× faster |
| subtract | 1,024 elements | 846.8 | 525.3 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,985.5 | 2,467.0 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 397.3 | 245.9 | 1.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,969.5 | 3,075.0 | 1.62× faster |
| zeros | 3 elements | 170.1 | 105.1 | 1.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,909.0 | 3,031.5 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,322.5 | 2,051.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,575.5 | 972.0 | 1.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,719.0 | 3,526.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,483.0 | 913.0 | 1.62× faster |
| in-place floor divide | 1,024 elements | 2,064.5 | 1,265.0 | 1.63× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 866.7 | 529.5 | 1.64× faster |
| integer operator.subtract | 1,024 elements, int64 | 702.0 | 428.0 | 1.64× faster |
| integer operator.add | 1,024 elements, int64 | 708.2 | 430.9 | 1.64× faster |
| absolute | 1,024 elements | 623.9 | 379.1 | 1.65× faster |
| indices | 32 × 32 | 3,038.6 | 1,844.4 | 1.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,715.5 | 2,252.5 | 1.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,702.0 | 3,451.0 | 1.65× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 937.0 | 566.5 | 1.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,678.0 | 2,222.5 | 1.65× faster |
| Output reuse: log | 512 × 3, float64 | 8,837.6 | 5,328.6 | 1.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,848.0 | 11,360.0 | 1.66× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,170.0 | 2,509.0 | 1.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,520.0 | 12,946.0 | 1.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,532.0 | 12,949.0 | 1.66× faster |
| log | 1,024 elements | 6,117.9 | 3,678.4 | 1.66× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,888.0 | 2,937.5 | 1.66× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,536.0 | 923.0 | 1.66× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,754.5 | 2,857.0 | 1.66× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,014.8 | 608.6 | 1.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,132.0 | 2,473.0 | 1.67× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,118.5 | 668.5 | 1.67× faster |
| frombuffer | 1,024 elements | 272.1 | 162.5 | 1.67× faster |
| isinf | 1,024 elements | 586.4 | 349.6 | 1.68× faster |
| greater | 1,024 elements | 547.6 | 326.0 | 1.68× faster |
| diagonal | 32 × 32 | 599.9 | 357.1 | 1.68× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,150.0 | 10,206.0 | 1.68× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,294.5 | 769.5 | 1.68× faster |
| array | 3 elements | 319.0 | 189.5 | 1.68× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,036.7 | 2,396.7 | 1.68× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,898.0 | 3,500.0 | 1.69× faster |
| diagonal | 1 × 3 | 627.2 | 371.9 | 1.69× faster |
| Output reuse: add | 512 × 3, float64 | 1,010.0 | 598.2 | 1.69× faster |
| var | 1,024 elements | 10,457.5 | 6,184.3 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 2,743.8 | 1,620.7 | 1.69× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,123.3 | 662.7 | 1.70× faster |
| ndim | 1,024 elements | 178.9 | 105.4 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,517.0 | 5,013.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,976.5 | 5,282.5 | 1.70× faster |
| logical or | 1,024 elements | 1,618.0 | 950.9 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,247.0 | 732.5 | 1.70× faster |
| where(condition): 1d | 8 elements | 372.9 | 219.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,753.5 | 5,135.5 | 1.70× faster |
| take | 1,024 elements | 2,265.6 | 1,326.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,557.5 | 911.5 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,238.5 | 12,421.0 | 1.71× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,791.0 | 2,217.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,944.5 | 2,891.0 | 1.71× faster |
| not equal | 1,024 elements | 547.7 | 320.2 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,561.5 | 912.0 | 1.71× faster |
| ndim | 3 elements | 179.7 | 104.9 | 1.71× faster |
| random.rand | 1,024 elements | 6,219.4 | 3,628.9 | 1.71× faster |
| Arguments: tobytes order | 512 × 3, float64 | 908.6 | 530.0 | 1.71× faster |
| less | 1,024 elements | 548.7 | 319.4 | 1.72× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,246.0 | 725.0 | 1.72× faster |
| copysign | 3 elements | 400.6 | 233.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,407.0 | 4,882.5 | 1.72× faster |
| fromiter | 3 elements | 546.3 | 317.1 | 1.72× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,235.0 | 716.0 | 1.72× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,271.0 | 736.5 | 1.73× faster |
| Array method: min | 1,024 elements | 763.8 | 442.5 | 1.73× faster |
| Arguments: take clip | 512 × 3, float64 | 2,522.8 | 1,459.7 | 1.73× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,250.5 | 723.0 | 1.73× faster |
| var | 3 elements | 8,528.3 | 4,930.7 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,563.0 | 3,215.0 | 1.73× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,556.0 | 898.0 | 1.73× faster |
| Output reuse: stack | 512 × 3, float64 | 6,950.9 | 4,007.8 | 1.73× faster |
| Output reuse: isinf | 512 × 3, float64 | 665.9 | 383.8 | 1.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,967.0 | 2,862.5 | 1.74× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,260.5 | 725.5 | 1.74× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,313.5 | 755.0 | 1.74× faster |
| exp | 1,024 elements | 6,032.0 | 3,464.4 | 1.74× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,272.5 | 727.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,287.0 | 735.0 | 1.75× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,219.6 | 1,263.4 | 1.76× faster |
| add | 3 elements | 370.2 | 210.7 | 1.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,765.0 | 10,673.5 | 1.76× faster |
| Output reuse: exp | 512 × 3, float64 | 8,693.8 | 4,941.5 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,408.0 | 11,022.5 | 1.76× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,893.0 | 2,778.0 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,295.0 | 12,083.5 | 1.76× faster |
| multiply | 3 elements | 370.5 | 209.5 | 1.77× faster |
| greater equal | 1,024 elements | 561.2 | 317.3 | 1.77× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,912.5 | 2,211.0 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,170.0 | 661.0 | 1.77× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 437.8 | 247.3 | 1.77× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,236.0 | 698.0 | 1.77× faster |
| empty like | 3 elements | 280.7 | 158.4 | 1.77× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,741.5 | 10,573.5 | 1.77× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,894.0 | 9,522.0 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,076.0 | 2,846.0 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,950.5 | 1,651.0 | 1.79× faster |
| subtract | 3 elements | 373.0 | 208.4 | 1.79× faster |
| Output reuse: clip | 512 × 3, float64 | 2,564.3 | 1,432.7 | 1.79× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,280.0 | 712.5 | 1.80× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 376.7 | 209.6 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,351.5 | 751.0 | 1.80× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,116.4 | 619.9 | 1.80× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,284.0 | 1,263.5 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,283.0 | 1,815.5 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,870.0 | 2,138.5 | 1.81× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,173.0 | 647.5 | 1.81× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,976.2 | 14,870.9 | 1.81× faster |
| Arguments: empty like shape | 512 × 3, float64 | 445.2 | 245.1 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,335.0 | 734.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,288.5 | 708.0 | 1.82× faster |
| fmin | 3 elements | 433.9 | 238.3 | 1.82× faster |
| Output reuse: isfinite | 512 × 3, float64 | 714.7 | 392.5 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,138.5 | 11,575.5 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,339.5 | 733.5 | 1.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,071.5 | 2,229.0 | 1.83× faster |
| size | 1,024 elements | 219.6 | 120.2 | 1.83× faster |
| empty like | 1,024 elements | 312.8 | 171.2 | 1.83× faster |
| atleast 2d | 3 elements | 462.5 | 253.1 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,526.0 | 3,022.0 | 1.83× faster |
| sinh | 3 elements | 399.4 | 218.4 | 1.83× faster |
| size | 3 elements | 220.4 | 120.1 | 1.84× faster |
| fabs | 3 elements | 364.6 | 198.6 | 1.84× faster |
| atleast 2d | 1,024 elements | 462.9 | 252.1 | 1.84× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,325.0 | 721.5 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,983.0 | 1,623.5 | 1.84× faster |
| fmax | 3 elements | 434.4 | 236.2 | 1.84× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,341.0 | 729.0 | 1.84× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,945.8 | 1,057.3 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,127.0 | 2,779.0 | 1.84× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,132.0 | 2,236.5 | 1.85× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,326.5 | 717.5 | 1.85× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,295.0 | 700.0 | 1.85× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,806.5 | 2,055.5 | 1.85× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,408.3 | 760.0 | 1.85× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 450.6 | 243.1 | 1.85× faster |
| column stack | 1,024 elements | 2,640.0 | 1,424.2 | 1.85× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,406.0 | 758.3 | 1.85× faster |
| empty | 1,024 elements | 219.1 | 118.0 | 1.86× faster |
| arcsinh | 3 elements | 407.3 | 219.3 | 1.86× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,357.0 | 730.0 | 1.86× faster |
| in-place power | 1,024 elements | 862.5 | 463.5 | 1.86× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 951.5 | 510.5 | 1.86× faster |
| Output reuse: radians | 8 × 3, float64 | 404.7 | 217.1 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,406.0 | 9,330.0 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,311.5 | 1,771.5 | 1.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,273.0 | 2,285.5 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,767.0 | 9,493.0 | 1.87× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,102.0 | 2,191.5 | 1.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,841.0 | 2,583.5 | 1.87× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 998.8 | 532.9 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,584.5 | 2,441.5 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,459.5 | 11,422.5 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,654.5 | 11,522.0 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,339.0 | 712.0 | 1.88× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,619.2 | 2,453.6 | 1.88× faster |
| bincount | 3 elements | 369.9 | 196.2 | 1.89× faster |
| Array method: max | 1,024 elements | 753.5 | 399.4 | 1.89× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 990.0 | 524.0 | 1.89× faster |
| bitwise or | 1,024 elements | 687.4 | 363.7 | 1.89× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,155.5 | 610.1 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,881.0 | 4,684.0 | 1.90× faster |
| Array method: copy | 3 elements | 243.1 | 128.1 | 1.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,902.0 | 2,051.0 | 1.90× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,361.0 | 714.5 | 1.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 2,098.5 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,352.5 | 9,099.5 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,563.5 | 819.0 | 1.91× faster |
| bitwise xor | 1,024 elements | 701.0 | 367.2 | 1.91× faster |
| Output reuse: take | 8 × 3, float64 | 1,647.4 | 862.7 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,334.0 | 2,265.0 | 1.91× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,347.0 | 703.5 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,322.5 | 690.5 | 1.92× faster |
| Array method: flatten | 3 elements | 248.2 | 129.4 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,256.0 | 1,697.5 | 1.92× faster |
| Arguments: bincount weights | 8 elements | 531.8 | 276.7 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 283.6 | 147.5 | 1.92× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 545.0 | 1.93× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,295.5 | 671.5 | 1.93× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,845.5 | 2,511.0 | 1.93× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,334.0 | 691.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,148.0 | 4,737.5 | 1.93× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,245.5 | 1,162.5 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,863.0 | 1,999.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,375.0 | 2,261.5 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,166.0 | 2,669.5 | 1.94× faster |
| interp.periodic | 1,024 elements | 38,249.0 | 19,763.3 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,756.0 | 3,490.0 | 1.94× faster |
| sin out | 8 elements | 433.1 | 223.6 | 1.94× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,295.0 | 668.5 | 1.94× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,307.5 | 674.5 | 1.94× faster |
| Array method: all | 1,024 elements | 1,335.0 | 688.2 | 1.94× faster |
| Output reuse: greater equal | 512 × 3, float64 | 825.6 | 425.3 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,781.0 | 3,491.5 | 1.94× faster |
| bitwise invert | 1,024 elements | 582.5 | 299.9 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,015.5 | 2,581.0 | 1.94× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,293.5 | 1,691.5 | 1.95× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,298.5 | 1,179.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,003.0 | 2,052.5 | 1.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,491.5 | 3,840.0 | 1.95× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,122.5 | 2,623.5 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,519.5 | 2,313.5 | 1.95× faster |
| logical xor | 3 elements | 370.6 | 189.7 | 1.95× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,366.0 | 699.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,534.0 | 2,828.5 | 1.96× faster |
| invert | 1,024 elements | 585.5 | 299.2 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 20,930.5 | 10,694.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,835.5 | 2,470.0 | 1.96× faster |
| Output reuse: greater | 512 × 3, float64 | 829.6 | 423.4 | 1.96× faster |
| log10 | 3 elements | 385.9 | 196.8 | 1.96× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,316.0 | 669.5 | 1.97× faster |
| logical or | 3 elements | 374.2 | 190.3 | 1.97× faster |
| rint | 3 elements | 364.2 | 185.2 | 1.97× faster |
| true divide | 3 elements | 356.8 | 181.4 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,126.0 | 2,600.5 | 1.97× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,146.5 | 581.5 | 1.97× faster |
| exp | 3 elements | 379.2 | 192.3 | 1.97× faster |
| divide | 3 elements | 357.3 | 181.1 | 1.97× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,011.5 | 2,033.0 | 1.97× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,316.5 | 1,680.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,816.0 | 2,439.5 | 1.97× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,312.0 | 1,677.5 | 1.97× faster |
| expm1 | 3 elements | 379.2 | 191.9 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,383.5 | 11,313.5 | 1.98× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,080.5 | 2,566.0 | 1.98× faster |
| 3D vector subtraction | pre-existing rows | 397.2 | 200.4 | 1.98× faster |
| integer less | 1,024 elements, int64 | 663.3 | 334.6 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.6 | 201.5 | 1.98× faster |
| fmin.different | 3 elements | 394.6 | 198.9 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,447.8 | 729.7 | 1.98× faster |
| 3D vector addition | pre-existing rows | 400.0 | 201.4 | 1.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,459.5 | 2,244.0 | 1.99× faster |
| 2D vector addition | pre-existing rows | 399.1 | 200.7 | 1.99× faster |
| 2D vector subtraction | pre-existing rows | 396.6 | 199.4 | 1.99× faster |
| nvarray | 1,024 elements | 330.6 | 166.2 | 1.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,561.5 | 2,795.0 | 1.99× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,129.0 | 566.0 | 1.99× faster |
| bitwise not | 1,024 elements | 597.7 | 299.5 | 2.00× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,398.8 | 2,704.9 | 2.00× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,676.0 | 5,849.6 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,663.0 | 2,336.0 | 2.00× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.6 | 200.1 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,191.0 | 8,607.0 | 2.00× faster |
| operator.xor | 1,024 elements | 711.6 | 356.0 | 2.00× faster |
| log1p | 3 elements | 391.2 | 195.6 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,990.5 | 2,495.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,881.5 | 3,433.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,620.0 | 807.5 | 2.01× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,199.0 | 2,588.0 | 2.01× faster |
| Output reuse: divide | 8 × 3, float64 | 655.3 | 326.2 | 2.01× faster |
| arctan2 | 3 elements | 403.1 | 200.5 | 2.01× faster |
| log2 | 3 elements | 382.8 | 190.2 | 2.01× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 462.5 | 229.5 | 2.02× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,144.5 | 567.5 | 2.02× faster |
| rad2deg | 3 elements | 329.8 | 163.5 | 2.02× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 453.0 | 224.5 | 2.02× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,059.0 | 2,507.0 | 2.02× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,091.5 | 540.5 | 2.02× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 472.0 | 233.5 | 2.02× faster |
| arcsin | 3 elements | 379.8 | 187.8 | 2.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,347.0 | 3,629.0 | 2.02× faster |
| degrees | 3 elements | 328.6 | 162.3 | 2.02× faster |
| integer greater equal | 1,024 elements, int64 | 672.8 | 331.8 | 2.03× faster |
| integer greater | 1,024 elements, int64 | 676.1 | 333.4 | 2.03× faster |
| Array method: flatten | 1,024 elements | 425.5 | 209.7 | 2.03× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,331.5 | 656.0 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,088.5 | 2,505.5 | 2.03× faster |
| log | 3 elements | 379.5 | 186.8 | 2.03× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,103.0 | 2,509.0 | 2.03× faster |
| deg2rad | 3 elements | 327.2 | 160.8 | 2.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,520.0 | 12,048.5 | 2.04× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,107.5 | 543.5 | 2.04× faster |
| integer less equal | 1,024 elements, int64 | 679.0 | 333.2 | 2.04× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,363.0 | 668.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,203.0 | 1,567.5 | 2.04× faster |
| operator.divmod | 3 elements | 990.5 | 484.7 | 2.04× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,303.5 | 637.5 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,704.0 | 2,300.0 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,778.0 | 2,336.0 | 2.05× faster |
| radians | 3 elements | 329.0 | 160.8 | 2.05× faster |
| arctan | 3 elements | 378.7 | 184.8 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,733.0 | 10,602.0 | 2.05× faster |
| where(condition): 2d | 8 × 2 | 662.5 | 323.0 | 2.05× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,557.3 | 2,707.6 | 2.05× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,391.0 | 677.5 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,272.0 | 1,592.5 | 2.05× faster |
| arange | 1,024 elements | 688.6 | 335.0 | 2.06× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 729.4 | 354.6 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,275.0 | 1,591.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,299.5 | 2,574.5 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,307.0 | 2,577.0 | 2.06× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 739.5 | 359.0 | 2.06× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 727.5 | 353.0 | 2.06× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,548.0 | 750.5 | 2.06× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,122.5 | 544.0 | 2.06× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,305.5 | 632.5 | 2.06× faster |
| integer divmod | 3 elements, int64 | 934.3 | 452.2 | 2.07× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,153.0 | 557.5 | 2.07× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,128.0 | 545.0 | 2.07× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 459.5 | 222.0 | 2.07× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,120.0 | 540.5 | 2.07× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,867.5 | 8,618.0 | 2.07× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,141.5 | 550.5 | 2.07× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 726.0 | 350.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,375.0 | 2,590.5 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,563.0 | 2,199.0 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,360.0 | 1,617.0 | 2.08× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 463.5 | 223.0 | 2.08× faster |
| random.uniform | 1,024 elements | 7,828.8 | 3,766.4 | 2.08× faster |
| integer remainder | 3 elements, int64 | 383.0 | 184.2 | 2.08× faster |
| cumprod | 1,024 elements | 5,273.6 | 2,534.1 | 2.08× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 473.5 | 227.5 | 2.08× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,245.5 | 2,520.0 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,076.0 | 1,477.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,459.5 | 1,661.0 | 2.08× faster |
| Output reuse: add | 8 × 3, float64 | 671.3 | 322.3 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,934.5 | 928.5 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,609.3 | 6,042.9 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,246.0 | 1,552.5 | 2.09× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,307.5 | 2,059.5 | 2.09× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,127.0 | 538.5 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,582.5 | 2,188.0 | 2.09× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,131.0 | 540.0 | 2.09× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 776.7 | 370.7 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,210.5 | 577.5 | 2.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,416.0 | 12,121.5 | 2.10× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,376.3 | 1,133.1 | 2.10× faster |
| Output reuse: concatenate | 8 × 3, float64 | 801.1 | 381.8 | 2.10× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 767.2 | 365.6 | 2.10× faster |
| signbit | 3 elements | 369.7 | 176.1 | 2.10× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,383.5 | 659.0 | 2.10× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,138.5 | 541.5 | 2.10× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,420.6 | 674.7 | 2.11× faster |
| prod | 1,024 elements | 2,399.9 | 1,138.6 | 2.11× faster |
| Output reuse: subtract | 8 × 3, float64 | 667.7 | 316.6 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,522.5 | 1,670.0 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,864.5 | 1,832.0 | 2.11× faster |
| Output reuse: multiply | 8 × 3, float64 | 668.8 | 316.6 | 2.11× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,042.0 | 1,439.0 | 2.11× faster |
| integer floor divide | 3 elements, int64 | 384.6 | 181.9 | 2.11× faster |
| Array method: astype | 3 elements | 308.9 | 145.8 | 2.12× faster |
| integer operator.invert | 1,024 elements, int64 | 625.2 | 294.9 | 2.12× faster |
| integer mod | 3 elements, int64 | 383.1 | 180.5 | 2.12× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,124.0 | 1,939.5 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,207.0 | 567.5 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,128.5 | 530.5 | 2.13× faster |
| integer equal | 1,024 elements, int64 | 588.2 | 276.3 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,220.0 | 573.0 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,192.5 | 8,543.0 | 2.13× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,163.5 | 546.0 | 2.13× faster |
| integer operator.less | 1,024 elements, int64 | 693.8 | 325.5 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,034.0 | 3,768.5 | 2.13× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 783.5 | 367.2 | 2.13× faster |
| Arguments: interp period | 512 elements | 16,859.2 | 7,899.8 | 2.13× faster |
| isfinite | 3 elements | 382.7 | 179.3 | 2.13× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,469.0 | 687.5 | 2.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,554.5 | 11,468.5 | 2.14× faster |
| Output reuse: equal | 512 × 3, float64 | 827.2 | 386.2 | 2.14× faster |
| Array method: copy | 1,024 elements | 429.4 | 200.4 | 2.14× faster |
| copy | 3 elements | 430.1 | 200.5 | 2.15× faster |
| isinf | 3 elements | 383.2 | 178.5 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,900.0 | 3,679.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,380.0 | 2,039.0 | 2.15× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,137.5 | 529.0 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,941.5 | 902.5 | 2.15× faster |
| integer operator.less equal | 1,024 elements, int64 | 705.3 | 327.6 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,224.5 | 568.5 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,127.5 | 1,913.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,605.5 | 2,595.0 | 2.16× faster |
| argmax | 1,024 elements | 1,098.5 | 508.4 | 2.16× faster |
| integer operator.greater | 1,024 elements, int64 | 706.0 | 326.2 | 2.16× faster |
| integer operator.greater equal | 1,024 elements, int64 | 704.6 | 325.2 | 2.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,932.0 | 11,507.0 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,314.5 | 1,527.0 | 2.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,327.5 | 5,679.0 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,794.5 | 2,208.0 | 2.17× faster |
| Output reuse: less | 512 × 3, float64 | 830.8 | 381.7 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,603.0 | 8,544.0 | 2.18× faster |
| isnan | 3 elements | 382.6 | 175.6 | 2.18× faster |
| right shift | 3 elements | 363.9 | 166.9 | 2.18× faster |
| Output reuse: sqrt | 8 × 3, float64 | 375.8 | 172.2 | 2.18× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,118.5 | 1,886.0 | 2.18× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,157.5 | 530.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,365.5 | 1,539.5 | 2.19× faster |
| Output reuse: rint | 8 × 3, float64 | 380.4 | 174.0 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,712.5 | 1,698.0 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,148.5 | 3,269.0 | 2.19× faster |
| Output reuse: sign | 8 × 3, float64 | 410.6 | 187.7 | 2.19× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,417.5 | 647.0 | 2.19× faster |
| floor | 3 elements | 338.5 | 154.5 | 2.19× faster |
| hypot | 3 elements | 376.2 | 171.6 | 2.19× faster |
| Output reuse: not equal | 512 × 3, float64 | 838.5 | 382.3 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,241.5 | 10,590.5 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,805.5 | 2,189.5 | 2.19× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,113.5 | 962.5 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,165.0 | 1,440.5 | 2.20× faster |
| arcsinh | 1,024 elements | 17,014.0 | 7,738.9 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,154.5 | 523.5 | 2.21× faster |
| bitwise xor | 3 elements | 363.9 | 165.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,196.5 | 3,263.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,593.5 | 10,696.0 | 2.21× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,212.5 | 1,455.9 | 2.21× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,398.0 | 633.5 | 2.21× faster |
| Output reuse: ceil | 8 × 3, float64 | 391.3 | 177.3 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,619.0 | 1,639.5 | 2.21× faster |
| ceil | 3 elements | 339.1 | 153.2 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,272.0 | 1,477.5 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,052.0 | 22,600.0 | 2.21× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 831.2 | 375.3 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,246.5 | 1,464.5 | 2.22× faster |
| Output reuse: floor | 8 × 3, float64 | 391.4 | 176.4 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 669.0 | 301.5 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,911.0 | 1,759.5 | 2.22× faster |
| searchsorted | 1,024 elements | 13,659.4 | 6,144.5 | 2.22× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,281.0 | 1,474.5 | 2.23× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,131.5 | 508.5 | 2.23× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,640.0 | 2,084.5 | 2.23× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,137.5 | 510.5 | 2.23× faster |
| Output reuse: less equal | 512 × 3, float64 | 843.4 | 378.5 | 2.23× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 670.0 | 300.5 | 2.23× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,122.4 | 1,399.6 | 2.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,403.5 | 628.5 | 2.23× faster |
| arange | 3 elements | 377.4 | 168.9 | 2.23× faster |
| integer pow | 3 elements, int64 | 362.9 | 162.4 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,376.5 | 22,533.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,222.0 | 1,440.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,314.5 | 1,474.5 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,954.0 | 1,758.5 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,588.5 | 8,266.5 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,846.0 | 8,375.0 | 2.25× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,410.6 | 626.6 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,218.0 | 541.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 850.5 | 376.5 | 2.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,885.0 | 1,276.5 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,921.5 | 10,139.0 | 2.26× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,142.0 | 505.0 | 2.26× faster |
| left shift | 3 elements | 369.2 | 163.2 | 2.26× faster |
| Output reuse: invert | 8 × 3, int64 | 375.8 | 166.1 | 2.26× faster |
| copysign | 1,024 elements | 1,249.5 | 552.2 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 899.5 | 397.0 | 2.27× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,280.0 | 564.5 | 2.27× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,978.0 | 2,194.5 | 2.27× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,082.2 | 476.9 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,798.5 | 1,672.5 | 2.27× faster |
| integer power | 3 elements, int64 | 369.2 | 162.5 | 2.27× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,286.0 | 566.0 | 2.27× faster |
| integer not equal | 1,024 elements, int64 | 624.6 | 274.7 | 2.27× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,143.0 | 502.0 | 2.28× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,137.5 | 499.5 | 2.28× faster |
| bitwise or | 3 elements | 372.2 | 163.4 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,253.5 | 549.5 | 2.28× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,356.0 | 594.0 | 2.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,632.5 | 2,028.5 | 2.28× faster |
| sqrt out | 8 elements | 374.9 | 164.0 | 2.29× faster |
| bitwise and | 3 elements | 372.8 | 162.9 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,253.0 | 547.5 | 2.29× faster |
| 3D vector component-wise division | pre-existing rows | 386.8 | 168.6 | 2.29× faster |
| Output reuse: negative | 8 × 3, float64 | 395.6 | 172.4 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,264.5 | 7,959.5 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,189.5 | 10,972.0 | 2.30× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,258.5 | 548.0 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,072.5 | 2,208.0 | 2.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,864.5 | 810.5 | 2.30× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,305.0 | 566.0 | 2.31× faster |
| Output reuse: abs | 8 × 3, float64 | 394.4 | 171.0 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 898.5 | 389.5 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,377.5 | 1,897.5 | 2.31× faster |
| Output reuse: signbit | 8 × 3, float64 | 378.7 | 164.1 | 2.31× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,265.0 | 548.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,838.0 | 2,092.0 | 2.31× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,166.0 | 504.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,788.0 | 2,067.5 | 2.32× faster |
| integer operator.equal | 1,024 elements, int64 | 626.7 | 270.4 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,326.5 | 7,900.5 | 2.32× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,843.5 | 2,080.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,860.5 | 798.5 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,937.5 | 1,689.5 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,317.0 | 565.0 | 2.33× faster |
| Output reuse: positive | 8 × 3, float64 | 392.5 | 168.3 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 680.0 | 291.5 | 2.33× faster |
| 2D vector component-wise division | pre-existing rows | 386.4 | 165.6 | 2.33× faster |
| integer multiply | 3 elements, int64 | 363.6 | 155.8 | 2.33× faster |
| sin | 3 elements | 343.1 | 147.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,415.5 | 7,888.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,966.0 | 1,698.0 | 2.34× faster |
| integer subtract | 3 elements, int64 | 362.6 | 155.1 | 2.34× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,601.5 | 684.5 | 2.34× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,872.5 | 2,079.5 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 682.0 | 291.0 | 2.34× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,326.0 | 565.5 | 2.34× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,087.0 | 1,316.5 | 2.34× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,285.0 | 547.5 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,207.0 | 7,754.0 | 2.35× faster |
| Array protocol: pickle | 3 int64 elements | 4,251.2 | 1,809.8 | 2.35× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,241.5 | 528.5 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 896.5 | 381.5 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,050.0 | 2,148.5 | 2.35× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,223.5 | 520.5 | 2.35× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,692.6 | 11,354.2 | 2.35× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,974.0 | 7,213.5 | 2.35× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,024.0 | 7,234.5 | 2.35× faster |
| integer less | 3 elements, int64 | 365.0 | 155.0 | 2.35× faster |
| integer not equal | 3 elements, int64 | 364.4 | 154.7 | 2.36× faster |
| integer operator.remainder | 3 elements, int64 | 406.4 | 172.3 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,456.0 | 617.0 | 2.36× faster |
| integer equal | 3 elements, int64 | 364.7 | 154.5 | 2.36× faster |
| operator.floordiv | 3 elements | 414.9 | 175.7 | 2.36× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,378.5 | 1,853.5 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,271.0 | 9,849.5 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 840.0 | 355.5 | 2.36× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,242.0 | 525.0 | 2.37× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,336.0 | 2,676.5 | 2.37× faster |
| arccos | 3 elements | 337.7 | 142.6 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 850.5 | 359.0 | 2.37× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,324.5 | 558.5 | 2.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,129.5 | 476.0 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,160.0 | 11,022.0 | 2.37× faster |
| integer greater | 3 elements, int64 | 365.8 | 154.1 | 2.37× faster |
| integer greater equal | 3 elements, int64 | 365.7 | 154.0 | 2.37× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,330.0 | 560.0 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 909.0 | 382.5 | 2.38× faster |
| maximum | 3 elements | 382.0 | 160.6 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,228.0 | 516.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,181.5 | 2,176.0 | 2.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,308.5 | 549.5 | 2.38× faster |
| Output reuse: isnan | 8 × 3, float64 | 393.4 | 165.2 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,370.5 | 2,254.5 | 2.38× faster |
| integer less equal | 3 elements, int64 | 364.5 | 152.8 | 2.39× faster |
| Output reuse: isfinite | 8 × 3, float64 | 401.4 | 168.1 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,230.0 | 1,352.5 | 2.39× faster |
| minimum | 3 elements | 382.3 | 159.9 | 2.39× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,401.5 | 586.0 | 2.39× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,272.5 | 532.0 | 2.39× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,818.5 | 1,596.0 | 2.39× faster |
| logical and | 3 elements | 373.8 | 156.2 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 870.5 | 363.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,389.5 | 2,246.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 921.5 | 384.0 | 2.40× faster |
| Output reuse: fabs | 8 × 3, float64 | 403.4 | 168.1 | 2.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,802.0 | 7,405.0 | 2.40× faster |
| right shift | 1,024 elements | 789.2 | 328.1 | 2.41× faster |
| divmod | 3 elements | 934.1 | 388.1 | 2.41× faster |
| copy | 1,024 elements | 645.6 | 268.2 | 2.41× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,940.5 | 1,221.0 | 2.41× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,171.0 | 486.0 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 865.5 | 359.0 | 2.41× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,672.0 | 693.5 | 2.41× faster |
| Output reuse: isinf | 8 × 3, float64 | 400.8 | 166.2 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,036.5 | 10,381.5 | 2.41× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,342.5 | 556.5 | 2.41× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,430.1 | 1,007.1 | 2.41× faster |
| not equal | 3 elements | 377.3 | 156.2 | 2.42× faster |
| integer add | 3 elements, int64 | 379.0 | 156.7 | 2.42× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,241.2 | 926.0 | 2.42× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,870.0 | 2,011.0 | 2.42× faster |
| transpose | 16 × 64 | 364.6 | 150.5 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,929.0 | 1,209.0 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 911.0 | 376.0 | 2.42× faster |
| greater | 3 elements | 379.3 | 156.4 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,322.0 | 10,440.5 | 2.43× faster |
| integer operator.not equal | 1,024 elements, int64 | 648.1 | 267.2 | 2.43× faster |
| less | 3 elements | 379.3 | 156.3 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,202.5 | 2,142.5 | 2.43× faster |
| integer power | 1,024 elements, int64 | 2,373.9 | 977.0 | 2.43× faster |
| equal | 3 elements | 379.1 | 156.0 | 2.43× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,289.6 | 530.6 | 2.43× faster |
| isscalar | 3 elements | 681.1 | 280.1 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,425.5 | 586.0 | 2.43× faster |
| tan | 3 elements | 361.8 | 148.6 | 2.43× faster |
| integer pow | 1,024 elements, int64 | 2,372.9 | 974.6 | 2.43× faster |
| cos | 3 elements | 359.2 | 147.4 | 2.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,122.0 | 5,377.0 | 2.44× faster |
| greater equal | 3 elements | 378.4 | 154.9 | 2.44× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,282.0 | 1,748.0 | 2.45× faster |
| less equal | 3 elements | 378.3 | 154.4 | 2.45× faster |
| repeat | 1,024 elements | 2,818.2 | 1,149.7 | 2.45× faster |
| Output reuse: right shift | 8 × 3, int64 | 780.6 | 318.2 | 2.45× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,376.0 | 1,783.5 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 867.0 | 352.5 | 2.46× faster |
| isscalar | 1,024 elements | 679.4 | 276.1 | 2.46× faster |
| result type | 1,024 elements | 184.2 | 74.8 | 2.46× faster |
| left shift | 1,024 elements | 716.3 | 290.6 | 2.46× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 570.3 | 231.2 | 2.47× faster |
| result type | 3 elements | 184.2 | 74.6 | 2.47× faster |
| nonzero | 3 elements | 523.5 | 212.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,909.5 | 3,199.0 | 2.47× faster |
| arcsin | 1,024 elements | 6,198.1 | 2,505.9 | 2.47× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 711.5 | 287.5 | 2.47× faster |
| integer positive | 3 elements, int64 | 329.0 | 132.9 | 2.48× faster |
| integer operator.power | 3 elements, int64 | 385.5 | 155.7 | 2.48× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,167.5 | 471.0 | 2.48× faster |
| transpose | 1 × 3 | 371.0 | 149.6 | 2.48× faster |
| operator.right shift | 3 elements | 395.4 | 159.4 | 2.48× faster |
| unravel index | 3 elements | 791.2 | 318.6 | 2.48× faster |
| shape | 3 elements | 205.4 | 82.7 | 2.48× faster |
| integer operator.power | 1,024 elements, int64 | 2,418.2 | 973.3 | 2.48× faster |
| shape | 1,024 elements | 205.5 | 82.7 | 2.48× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,288.5 | 518.5 | 2.49× faster |
| bitwise invert | 3 elements | 330.3 | 132.9 | 2.49× faster |
| bitwise not | 3 elements | 330.3 | 132.9 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,012.5 | 9,653.5 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 768.5 | 308.5 | 2.49× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,825.0 | 732.5 | 2.49× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,363.0 | 547.0 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 681.5 | 273.5 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,074.0 | 431.0 | 2.49× faster |
| invert | 3 elements | 330.1 | 132.4 | 2.49× faster |
| Arguments: tobytes order | 8 × 3, float64 | 379.7 | 152.2 | 2.49× faster |
| integer negative | 3 elements, int64 | 334.5 | 133.9 | 2.50× faster |
| Output reuse: hypot | 8 × 3, float64 | 831.9 | 333.0 | 2.50× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,446.0 | 6,965.0 | 2.50× faster |
| reshape | 1,024 elements | 620.9 | 247.6 | 2.51× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,062.5 | 1,619.0 | 2.51× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,131.0 | 849.1 | 2.51× faster |
| arctan | 1,024 elements | 6,254.0 | 2,488.0 | 2.51× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,042.0 | 1,608.0 | 2.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,969.0 | 1,180.5 | 2.52× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,224.0 | 1,281.0 | 2.52× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,553.5 | 6,966.0 | 2.52× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 744.5 | 295.0 | 2.52× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,331.0 | 1,716.0 | 2.52× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,388.5 | 549.5 | 2.53× faster |
| squared distance | 1,024 elements | 1,771.1 | 700.8 | 2.53× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,405.5 | 555.5 | 2.53× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,151.5 | 1,640.5 | 2.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,891.0 | 747.0 | 2.53× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 753.5 | 297.5 | 2.53× faster |
| positive | 3 elements | 336.4 | 132.8 | 2.53× faster |
| Output reuse: left shift | 8 × 3, int64 | 789.2 | 311.5 | 2.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,496.5 | 1,774.5 | 2.53× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,400.5 | 552.5 | 2.53× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,921.0 | 1,152.0 | 2.54× faster |
| log1p | 1,024 elements | 8,395.6 | 3,309.6 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,126.5 | 9,508.5 | 2.54× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 949.3 | 374.1 | 2.54× faster |
| operator.xor | 3 elements | 398.1 | 156.8 | 2.54× faster |
| operator.left shift | 3 elements | 400.4 | 157.5 | 2.54× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,090.5 | 1,214.5 | 2.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,326.5 | 1,700.0 | 2.55× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,940.0 | 3,511.1 | 2.55× faster |
| in-place right shift | 1,024 elements | 1,365.0 | 535.5 | 2.55× faster |
| interp.unordered | 3 elements | 791.3 | 310.4 | 2.55× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,001.0 | 1,176.5 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,565.0 | 1,788.5 | 2.55× faster |
| logical not | 3 elements | 338.6 | 132.6 | 2.55× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,452.0 | 568.5 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,188.5 | 9,077.5 | 2.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,401.0 | 2,505.0 | 2.56× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,895.3 | 741.7 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,340.0 | 1,698.0 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,007.5 | 9,001.0 | 2.56× faster |
| sign | 3 elements | 343.3 | 134.3 | 2.56× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,362.5 | 533.0 | 2.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,122.0 | 3,176.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,248.5 | 3,224.5 | 2.56× faster |
| integer operator.bitwise and | 3 elements, int64 | 402.5 | 157.3 | 2.56× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,097.8 | 1,600.5 | 2.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,353.0 | 1,700.0 | 2.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,854.0 | 1,504.0 | 2.56× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,395.0 | 544.0 | 2.56× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,983.9 | 773.6 | 2.56× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,384.0 | 539.5 | 2.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,394.0 | 542.5 | 2.57× faster |
| interp | 3 elements | 787.0 | 305.7 | 2.57× faster |
| operator.right shift | 1,024 elements | 828.7 | 321.8 | 2.58× faster |
| random.randint | 1,024 elements | 11,570.6 | 4,490.3 | 2.58× faster |
| around.decimals | 3 elements | 2,315.0 | 897.4 | 2.58× faster |
| vstack | 1,024 elements | 2,403.2 | 930.8 | 2.58× faster |
| unique: return counts | 512 elements | 12,473.9 | 4,822.5 | 2.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,312.5 | 1,666.5 | 2.59× faster |
| integer absolute | 3 elements, int64 | 329.7 | 127.4 | 2.59× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,353.5 | 523.0 | 2.59× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,382.5 | 534.0 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,517.0 | 2,128.5 | 2.59× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,379.5 | 1,689.5 | 2.59× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,573.0 | 1,763.0 | 2.59× faster |
| integer abs | 3 elements, int64 | 330.9 | 127.5 | 2.60× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,335.5 | 1,670.5 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,536.0 | 2,128.5 | 2.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,374.0 | 1,681.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,391.0 | 2,071.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,166.0 | 1,216.0 | 2.60× faster |
| integer minimum | 3 elements, int64 | 371.5 | 142.6 | 2.61× faster |
| matmul | 1,024 elements | 859.9 | 329.9 | 2.61× faster |
| integer operator.bitwise or | 3 elements, int64 | 407.1 | 156.1 | 2.61× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,471.0 | 1,713.0 | 2.61× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,630.5 | 1,774.0 | 2.61× faster |
| integer maximum | 3 elements, int64 | 373.5 | 142.9 | 2.61× faster |
| Output reuse: round | 8 × 3, float64 | 962.7 | 368.0 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,815.0 | 1,840.5 | 2.62× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 20,996.5 | 8,025.0 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,372.0 | 1,669.5 | 2.62× faster |
| log2 | 1,024 elements | 7,425.2 | 2,829.1 | 2.62× faster |
| integer operator.subtract | 3 elements, int64 | 390.1 | 148.6 | 2.63× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,116.5 | 6,901.0 | 2.63× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,028.5 | 1,533.0 | 2.63× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,433.0 | 1,684.5 | 2.63× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,268.5 | 481.5 | 2.63× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,146.5 | 1,193.5 | 2.64× faster |
| frombuffer.offset | 3 elements | 478.0 | 181.3 | 2.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,300.5 | 9,583.5 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,403.5 | 531.5 | 2.64× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,425.5 | 539.0 | 2.64× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,218.1 | 3,483.1 | 2.65× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,430.5 | 540.5 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,981.5 | 1,503.5 | 2.65× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,317.5 | 496.0 | 2.66× faster |
| integer operator.multiply | 3 elements, int64 | 393.4 | 148.1 | 2.66× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,115.5 | 1,172.0 | 2.66× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,755.0 | 1,411.5 | 2.66× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,350.0 | 507.0 | 2.66× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,505.5 | 1,691.5 | 2.66× faster |
| Output reuse: vecdot | 8 × 3, float64 | 967.9 | 363.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,436.0 | 538.5 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,447.5 | 542.5 | 2.67× faster |
| round.decimals | 3 elements | 2,311.7 | 865.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 703.0 | 263.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,669.0 | 1,370.0 | 2.68× faster |
| argmin | 1,024 elements | 1,101.6 | 411.2 | 2.68× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 397.6 | 148.4 | 2.68× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,449.5 | 539.5 | 2.69× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,176.5 | 1,554.0 | 2.69× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,742.5 | 6,971.0 | 2.69× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,026.0 | 753.5 | 2.69× faster |
| count nonzero | 3 elements | 268.2 | 99.7 | 2.69× faster |
| sqrt | 3 elements | 327.8 | 121.8 | 2.69× faster |
| operator.left shift | 1,024 elements | 757.1 | 281.3 | 2.69× faster |
| integer operator.equal | 3 elements, int64 | 397.4 | 147.6 | 2.69× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,955.5 | 9,268.5 | 2.69× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,603.5 | 2,081.0 | 2.69× faster |
| Output reuse: take | 512 × 3, float64 | 3,788.8 | 1,406.0 | 2.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,462.5 | 542.5 | 2.70× faster |
| integer operator.greater equal | 3 elements, int64 | 395.2 | 146.5 | 2.70× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 692.0 | 256.5 | 2.70× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,833.3 | 4,014.9 | 2.70× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,418.0 | 525.5 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,258.5 | 1,577.5 | 2.70× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,575.5 | 2,065.0 | 2.70× faster |
| array equal | 1,024 elements | 1,606.5 | 594.5 | 2.70× faster |
| integer operator.less equal | 3 elements, int64 | 396.5 | 146.7 | 2.70× faster |
| integer operator.not equal | 3 elements, int64 | 396.7 | 146.6 | 2.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,738.5 | 2,120.5 | 2.71× faster |
| integer operator.greater | 3 elements, int64 | 394.9 | 145.8 | 2.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,539.0 | 568.0 | 2.71× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,063.0 | 7,032.0 | 2.71× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,564.5 | 6,843.0 | 2.71× faster |
| integer true divide | 3 elements, int64 | 801.6 | 295.4 | 2.71× faster |
| integer operator.less | 3 elements, int64 | 398.2 | 146.6 | 2.72× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,226.5 | 1,187.5 | 2.72× faster |
| integer divide | 3 elements, int64 | 803.4 | 295.4 | 2.72× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,862.2 | 4,727.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,341.5 | 1,227.5 | 2.72× faster |
| frombuffer.offset | 1,024 elements | 488.1 | 179.2 | 2.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,768.5 | 2,117.5 | 2.72× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,201.0 | 1,175.0 | 2.72× faster |
| nonzero | 1,024 elements | 2,925.4 | 1,073.3 | 2.73× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,650.0 | 2,072.5 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,758.0 | 1,377.5 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,516.5 | 2,019.0 | 2.73× faster |
| reshape | 3 elements | 630.3 | 229.7 | 2.74× faster |
| dot | 1,024 elements | 646.7 | 235.6 | 2.74× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,781.5 | 1,376.5 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,849.5 | 1,400.5 | 2.75× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,596.0 | 4,579.1 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,419.5 | 1,967.5 | 2.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,346.5 | 488.5 | 2.76× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,445.0 | 524.0 | 2.76× faster |
| Output reuse: argmax | 512 × 3, float64 | 5,001.0 | 1,812.9 | 2.76× faster |
| diff | 1,024 elements | 2,354.4 | 853.3 | 2.76× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,309.5 | 474.5 | 2.76× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,431.0 | 518.5 | 2.76× faster |
| vstack | 3 elements | 1,761.4 | 637.9 | 2.76× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,444.0 | 522.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,798.5 | 1,372.5 | 2.77× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,493.6 | 899.8 | 2.77× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,387.5 | 500.5 | 2.77× faster |
| broadcast arrays | 1,024 elements | 1,047.5 | 377.8 | 2.77× faster |
| integer operator.invert | 3 elements, int64 | 350.5 | 126.4 | 2.77× faster |
| integer operator.add | 3 elements, int64 | 408.0 | 147.1 | 2.77× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,407.5 | 506.5 | 2.78× faster |
| arccos | 1,024 elements | 6,350.8 | 2,283.7 | 2.78× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,386.5 | 498.5 | 2.78× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,820.5 | 1,370.5 | 2.79× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,469.5 | 527.0 | 2.79× faster |
| argwhere | 1,024 elements | 5,217.1 | 1,870.3 | 2.79× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,962.0 | 6,796.0 | 2.79× faster |
| integer operator.negative | 3 elements, int64 | 356.6 | 127.7 | 2.79× faster |
| inner | 1,024 elements | 789.5 | 282.5 | 2.79× faster |
| linspace: dtype=bool | 512 samples | 6,121.8 | 2,185.5 | 2.80× faster |
| diag | 3 elements | 1,000.0 | 356.9 | 2.80× faster |
| array equiv | 1,024 elements | 1,942.5 | 692.8 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,778.0 | 1,341.0 | 2.82× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,491.0 | 529.0 | 2.82× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,422.0 | 1,922.5 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,431.0 | 1,923.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,420.0 | 1,209.0 | 2.83× faster |
| fliplr | 1,024 elements | 344.1 | 121.6 | 2.83× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,653.8 | 3,409.8 | 2.83× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 733.5 | 259.0 | 2.83× faster |
| linspace: dtype=float64 | 512 samples | 5,556.1 | 1,961.6 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,638.5 | 2,343.5 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,405.5 | 495.5 | 2.84× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,465.5 | 516.5 | 2.84× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,478.5 | 2,279.5 | 2.84× faster |
| fliplr | 3 elements | 343.5 | 120.8 | 2.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,391.5 | 488.5 | 2.85× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,489.5 | 1,225.0 | 2.85× faster |
| column stack | 3 elements | 1,616.3 | 567.2 | 2.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,462.5 | 1,561.0 | 2.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,430.5 | 500.0 | 2.86× faster |
| negative | 3 elements | 345.7 | 120.8 | 2.86× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,615.5 | 2,307.5 | 2.87× faster |
| ptp | 1,024 elements | 2,370.0 | 825.3 | 2.87× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,148.5 | 4,578.5 | 2.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,572.0 | 2,285.5 | 2.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,375.0 | 477.5 | 2.88× faster |
| sort | 3 elements, non-monotonic | 818.8 | 284.3 | 2.88× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,413.5 | 490.5 | 2.88× faster |
| absolute | 3 elements | 347.6 | 120.6 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,553.5 | 1,232.5 | 2.88× faster |
| integer operator.absolute | 3 elements, int64 | 351.4 | 121.7 | 2.89× faster |
| linspace: dtype=int64 | 512 samples | 6,981.5 | 2,416.7 | 2.89× faster |
| flatnonzero | 1,024 elements | 3,354.1 | 1,160.7 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,513.0 | 1,215.0 | 2.89× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,007.5 | 694.0 | 2.89× faster |
| abs | 3 elements | 349.6 | 120.7 | 2.90× faster |
| 3D vector absolute value | pre-existing rows | 346.8 | 119.7 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,401.0 | 482.0 | 2.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,459.5 | 502.0 | 2.91× faster |
| 2D vector absolute value | pre-existing rows | 347.2 | 119.1 | 2.92× faster |
| in-place mod | 3 elements | 955.5 | 327.0 | 2.92× faster |
| integer operator.true divide | 3 elements, int64 | 830.1 | 283.7 | 2.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,200.5 | 1,093.5 | 2.93× faster |
| Arguments: unique equal nan | 512 elements | 11,141.3 | 3,791.7 | 2.94× faster |
| integer operator.positive | 3 elements, int64 | 363.7 | 123.7 | 2.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,474.0 | 1,179.5 | 2.95× faster |
| Output reuse: stack | 8 × 3, float64 | 2,141.6 | 726.2 | 2.95× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,210.9 | 749.5 | 2.95× faster |
| array equiv | 3 elements | 1,445.4 | 489.1 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,457.0 | 2,178.5 | 2.96× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,380.5 | 465.5 | 2.97× faster |
| Output reuse: minimum | 8 × 3, float64 | 675.4 | 227.7 | 2.97× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,491.1 | 3,197.2 | 2.97× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,236.3 | 416.3 | 2.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,748.5 | 2,609.0 | 2.97× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,440.5 | 485.0 | 2.97× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,486.0 | 500.0 | 2.97× faster |
| diag | 32 elements | 1,343.5 | 451.7 | 2.97× faster |
| squared length | 1,024 elements | 680.5 | 228.6 | 2.98× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,557.5 | 7,216.0 | 2.99× faster |
| stack | 1,024 elements | 2,538.8 | 849.7 | 2.99× faster |
| flatnonzero | 3 elements | 884.2 | 295.6 | 2.99× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,422.0 | 475.0 | 2.99× faster |
| in-place bitwise xor | 1,024 elements | 1,193.0 | 398.5 | 2.99× faster |
| 3D vector unary plus | pre-existing rows | 370.1 | 123.6 | 2.99× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,367.5 | 456.5 | 3.00× faster |
| 2D vector unary plus | pre-existing rows | 369.4 | 123.2 | 3.00× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,917.1 | 4,967.6 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,428.5 | 2,140.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,461.0 | 486.0 | 3.01× faster |
| broadcast arrays | 3 elements | 1,071.5 | 355.8 | 3.01× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,029.5 | 1,337.0 | 3.01× faster |
| random.rand | 3 elements | 540.3 | 179.0 | 3.02× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,535.0 | 5,144.0 | 3.02× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,550.5 | 1,173.0 | 3.03× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,336.0 | 7,046.5 | 3.03× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,816.0 | 2,580.5 | 3.03× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,458.5 | 481.5 | 3.03× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,453.0 | 479.5 | 3.03× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,906.0 | 1,618.0 | 3.03× faster |
| Arguments: index range | 512 × 3, float64 | 26,661.1 | 8,782.3 | 3.04× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 606.8 | 199.7 | 3.04× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,510.0 | 5,099.5 | 3.04× faster |
| isneginf | 1,024 elements | 1,750.5 | 575.2 | 3.04× faster |
| eye | 2 × 2 | 1,013.0 | 332.8 | 3.04× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,904.0 | 1,610.0 | 3.05× faster |
| Output reuse: maximum | 8 × 3, float64 | 677.0 | 221.3 | 3.06× faster |
| around | 1,024 elements | 1,406.8 | 459.8 | 3.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,438.0 | 7,005.5 | 3.06× faster |
| integer positive | 1,024 elements, int64 | 588.2 | 192.1 | 3.06× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,675.6 | 4,463.8 | 3.06× faster |
| expm1 | 1,024 elements | 7,488.3 | 2,443.3 | 3.06× faster |
| bool | scalar 3 | 255.7 | 83.4 | 3.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,198.5 | 1,041.5 | 3.07× faster |
| operator.matmul | 1,024 elements | 906.0 | 294.9 | 3.07× faster |
| integer divmod | 1,024 elements, int64 | 10,105.0 | 3,286.8 | 3.07× faster |
| bool | scalar 1,024 | 255.9 | 83.2 | 3.08× faster |
| operator.divmod | 1,024 elements | 10,222.9 | 3,322.9 | 3.08× faster |
| array equal | 3 elements | 1,221.0 | 396.1 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,377.0 | 445.5 | 3.09× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,996.0 | 4,825.5 | 3.11× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,075.5 | 4,846.5 | 3.11× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,164.6 | 694.5 | 3.12× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,178.9 | 698.2 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,952.0 | 1,266.0 | 3.12× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,158.5 | 1,650.0 | 3.13× faster |
| Output reuse: clip | 8 × 3, float64 | 1,899.1 | 605.7 | 3.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,282.0 | 1,365.0 | 3.14× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 799.0 | 254.0 | 3.15× faster |
| linspace: retstep=True | 512 samples | 5,301.5 | 1,680.2 | 3.16× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,929.9 | 611.4 | 3.16× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,107.0 | 350.7 | 3.16× faster |
| Array method: prod | 3 elements | 655.6 | 207.5 | 3.16× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,825.5 | 1,526.0 | 3.16× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,072.6 | 2,228.9 | 3.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,703.5 | 1,166.5 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,102.0 | 1,292.0 | 3.17× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,290.0 | 7,020.0 | 3.18× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,458.0 | 458.5 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,753.0 | 1,494.0 | 3.18× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,019.2 | 634.6 | 3.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,444.0 | 453.5 | 3.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,495.5 | 468.0 | 3.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,219.0 | 1,632.5 | 3.20× faster |
| 3D vector negation | pre-existing rows | 364.0 | 113.8 | 3.20× faster |
| 2D vector negation | pre-existing rows | 363.9 | 113.6 | 3.20× faster |
| in-place floor divide | 3 elements | 995.0 | 310.5 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,419.5 | 442.5 | 3.21× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,535.5 | 478.3 | 3.21× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,480.0 | 5,755.0 | 3.21× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 371.2 | 115.5 | 3.21× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,139.9 | 975.4 | 3.22× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,610.9 | 499.5 | 3.23× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,613.5 | 1,429.5 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,989.5 | 1,236.0 | 3.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,148.5 | 1,594.5 | 3.23× faster |
| nanmin | 1,024 elements, finite/NaN | 2,893.0 | 895.9 | 3.23× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,127.5 | 1,277.5 | 3.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,570.0 | 1,410.5 | 3.24× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,471.1 | 453.8 | 3.24× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,580.8 | 3,571.2 | 3.24× faster |
| Arguments: searchsorted right | 512 elements | 970.5 | 298.5 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,211.0 | 372.0 | 3.26× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,653.7 | 813.8 | 3.26× faster |
| diff | 3 elements | 1,730.1 | 530.2 | 3.26× faster |
| trace | 32 × 32 | 1,004.0 | 307.6 | 3.26× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,498.5 | 459.0 | 3.26× faster |
| full | 1,024 elements | 985.6 | 301.7 | 3.27× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,911.5 | 890.2 | 3.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,158.5 | 1,270.5 | 3.27× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 685.5 | 209.2 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,738.5 | 3,571.5 | 3.29× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,892.6 | 575.2 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,059.5 | 1,232.0 | 3.30× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,663.0 | 1,716.5 | 3.30× faster |
| log10 | 1,024 elements | 9,352.7 | 2,833.3 | 3.30× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 704.6 | 213.0 | 3.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,409.5 | 426.0 | 3.31× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,521.4 | 459.6 | 3.31× faster |
| Output reuse: fmin | 8 × 3, float64 | 685.1 | 206.5 | 3.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,629.0 | 1,395.0 | 3.32× faster |
| cumsum | 1,024 elements | 3,877.5 | 1,168.5 | 3.32× faster |
| Array protocol: contains | 1,024 int64 elements | 1,893.3 | 570.4 | 3.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,658.0 | 1,703.5 | 3.32× faster |
| full like | 1,024 elements | 1,142.4 | 343.8 | 3.32× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 675.6 | 203.2 | 3.32× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,577.0 | 1,376.5 | 3.33× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,918.4 | 877.6 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,738.5 | 1,424.0 | 3.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,190.5 | 1,256.5 | 3.34× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,593.0 | 1,373.0 | 3.35× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,434.0 | 428.5 | 3.35× faster |
| Output reuse: fmax | 8 × 3, float64 | 679.9 | 203.1 | 3.35× faster |
| moveaxis | 1 × 3 | 2,115.6 | 631.3 | 3.35× faster |
| moveaxis | 16 × 64 | 2,109.4 | 629.0 | 3.35× faster |
| distance | 1,024 elements | 2,504.3 | 746.2 | 3.36× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,681.5 | 1,692.5 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,719.0 | 3,490.5 | 3.36× faster |
| all | 1,024 elements | 2,127.3 | 633.3 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,540.0 | 3,732.5 | 3.36× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,194.2 | 948.9 | 3.37× faster |
| take | 3 elements | 834.2 | 247.8 | 3.37× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,599.0 | 1,366.0 | 3.37× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,520.6 | 451.5 | 3.37× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,978.9 | 586.8 | 3.37× faster |
| eye | 32 × 32 | 1,444.1 | 428.2 | 3.37× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,149.5 | 5,677.0 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,063.5 | 1,204.0 | 3.38× faster |
| Output reuse: greater equal | 8 × 3, float64 | 651.2 | 192.9 | 3.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,973.0 | 1,176.5 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,597.5 | 3,421.0 | 3.39× faster |
| round | 1,024 elements | 1,366.7 | 402.9 | 3.39× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,269.0 | 374.0 | 3.39× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 824.0 | 242.5 | 3.40× faster |
| integer operator.positive | 1,024 elements, int64 | 634.8 | 186.6 | 3.40× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,437.3 | 716.3 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,400.0 | 3,644.0 | 3.40× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,699.0 | 4,025.1 | 3.40× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,701.0 | 1,672.5 | 3.41× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,433.0 | 3,647.0 | 3.41× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,374.5 | 403.0 | 3.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,465.0 | 429.5 | 3.41× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,737.0 | 1,095.0 | 3.41× faster |
| Output reuse: equal | 8 × 3, float64 | 656.7 | 192.0 | 3.42× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,135.5 | 1,208.5 | 3.42× faster |
| isposinf | 1,024 elements | 2,193.1 | 640.7 | 3.42× faster |
| Output reuse: positive | 512 × 3, float64 | 1,013.1 | 295.5 | 3.43× faster |
| Output reuse: not equal | 8 × 3, float64 | 666.6 | 194.4 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,541.5 | 3,355.5 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,292.5 | 1,247.5 | 3.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,030.0 | 1,461.5 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,531.5 | 3,635.5 | 3.45× faster |
| trace | 1 × 3 | 990.7 | 286.8 | 3.45× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,851.8 | 535.0 | 3.46× faster |
| Output reuse: less | 8 × 3, float64 | 664.1 | 191.7 | 3.46× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,026.5 | 6,065.0 | 3.47× faster |
| ix  | 1,024 elements | 1,842.3 | 531.4 | 3.47× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,449.5 | 418.0 | 3.47× faster |
| Output reuse: less equal | 8 × 3, float64 | 653.2 | 188.3 | 3.47× faster |
| Array method: any | 3 elements | 1,134.6 | 326.7 | 3.47× faster |
| Array protocol: reversed | 1,024 int64 elements | 27,244.3 | 7,835.3 | 3.48× faster |
| Arguments: index range | 8 × 3, float64 | 2,137.2 | 613.8 | 3.48× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,473.0 | 423.0 | 3.48× faster |
| Output reuse: copysign | 8 × 3, float64 | 651.2 | 186.9 | 3.48× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,594.0 | 5,618.5 | 3.49× faster |
| where(condition): 2d | 512 × 2 | 5,460.5 | 1,564.6 | 3.49× faster |
| in-place bitwise or | 1,024 elements | 1,234.0 | 352.5 | 3.50× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,695.9 | 1,055.6 | 3.50× faster |
| rollaxis | 1 × 3 | 611.1 | 174.4 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,790.0 | 1,366.5 | 3.51× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,658.5 | 1,328.0 | 3.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,434.5 | 408.5 | 3.51× faster |
| nanmax | 1,024 elements, finite/NaN | 2,849.1 | 811.3 | 3.51× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,521.5 | 433.0 | 3.51× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,592.5 | 1,589.0 | 3.52× faster |
| Output reuse: greater | 8 × 3, float64 | 662.8 | 188.2 | 3.52× faster |
| rollaxis | 16 × 64 | 616.4 | 174.8 | 3.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,929.5 | 1,114.0 | 3.53× faster |
| Output reuse: argmin | 8 × 3, float64 | 926.8 | 262.7 | 3.53× faster |
| sin | 1,024 elements | 6,806.4 | 1,926.2 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,657.5 | 3,298.5 | 3.53× faster |
| in-place left shift | 1,024 elements | 1,211.0 | 342.0 | 3.54× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,311.5 | 370.0 | 3.54× faster |
| sin out | 512 elements | 4,023.1 | 1,133.1 | 3.55× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,644.4 | 1,026.1 | 3.55× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,004.0 | 5,627.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,569.0 | 3,253.0 | 3.56× faster |
| stack | 3 elements | 1,795.1 | 504.4 | 3.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,422.0 | 399.5 | 3.56× faster |
| int64 | scalar 3 | 289.9 | 81.3 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,174.0 | 3,133.5 | 3.57× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,274.0 | 357.0 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,241.0 | 3,146.5 | 3.57× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,483.5 | 6,006.0 | 3.58× faster |
| cross | 1,024 × 3 | 22,888.3 | 6,398.3 | 3.58× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,272.3 | 913.9 | 3.58× faster |
| in-place power | 3 elements | 494.5 | 138.0 | 3.58× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,517.5 | 423.0 | 3.59× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,417.8 | 672.2 | 3.60× faster |
| Array method: sum | 1,024 elements | 809.6 | 224.8 | 3.60× faster |
| Output reuse: argmax | 8 × 3, float64 | 937.6 | 260.1 | 3.60× faster |
| ix  | 3 elements | 1,857.0 | 514.2 | 3.61× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,951.0 | 6,077.0 | 3.61× faster |
| Array method: max | 3 elements | 581.5 | 160.9 | 3.61× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,581.9 | 436.6 | 3.62× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,760.5 | 7,659.0 | 3.62× faster |
| Output reuse: cos | 512 × 3, float64 | 10,731.7 | 2,945.6 | 3.64× faster |
| in-place bitwise and | 1,024 elements | 1,220.0 | 334.5 | 3.65× faster |
| intp | scalar 1,024 | 294.0 | 80.6 | 3.65× faster |
| Array method: min | 3 elements | 585.5 | 159.9 | 3.66× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,317.0 | 3,630.5 | 3.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,685.0 | 1,273.0 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,807.0 | 3,205.5 | 3.68× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,555.0 | 1,779.5 | 3.68× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,677.0 | 1,268.5 | 3.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,769.0 | 1,293.0 | 3.69× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,421.0 | 385.0 | 3.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,710.9 | 1,001.4 | 3.71× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,266.5 | 610.8 | 3.71× faster |
| outer | 1,024 elements | 11,459.9 | 3,086.8 | 3.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,761.0 | 1,280.5 | 3.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,019.0 | 3,230.0 | 3.72× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,875.0 | 2,915.0 | 3.73× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,212.3 | 324.8 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,667.5 | 3,654.0 | 3.74× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,300.0 | 882.2 | 3.74× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,198.1 | 320.0 | 3.74× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,707.5 | 989.4 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,273.0 | 339.5 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,073.5 | 3,218.0 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,381.5 | 3,566.5 | 3.75× faster |
| ravel multi index | 3 elements | 994.6 | 264.7 | 3.76× faster |
| hstack | 1,024 elements | 1,997.6 | 531.6 | 3.76× faster |
| cos | 1,024 elements | 7,588.6 | 2,019.1 | 3.76× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,801.5 | 5,795.0 | 3.76× faster |
| Output reuse: sin | 512 × 3, float64 | 10,312.7 | 2,740.2 | 3.76× faster |
| Array protocol: iter | 1,024 int64 elements | 28,802.8 | 7,638.8 | 3.77× faster |
| int64 | scalar 1,024 | 308.9 | 81.5 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,446.0 | 3,542.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,214.5 | 583.0 | 3.80× faster |
| amin | 1,024 elements | 1,485.4 | 390.2 | 3.81× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,628.9 | 426.6 | 3.82× faster |
| fabs | 1,024 elements | 1,763.8 | 461.5 | 3.82× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,654.5 | 1,734.0 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,060.0 | 2,880.0 | 3.84× faster |
| intp | scalar 3 | 314.8 | 81.9 | 3.84× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,944.5 | 3,100.0 | 3.85× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,239.5 | 1,358.0 | 3.86× faster |
| Output reuse: tan | 512 × 3, float64 | 11,009.6 | 2,852.0 | 3.86× faster |
| linspace: endpoint=False | 512 samples | 4,864.7 | 1,256.8 | 3.87× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,004.4 | 515.5 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,318.5 | 1,367.5 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,684.5 | 1,201.0 | 3.90× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,082.0 | 1,046.5 | 3.90× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,825.0 | 1,235.0 | 3.91× faster |
| degrees | 1,024 elements | 1,744.8 | 444.1 | 3.93× faster |
| Output reuse: radians | 512 × 3, float64 | 2,411.1 | 613.2 | 3.93× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,125.5 | 2,829.0 | 3.93× faster |
| full like | 3 elements | 839.0 | 213.1 | 3.94× faster |
| meshgrid | two 32-element vectors | 11,147.3 | 2,828.4 | 3.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,567.5 | 3,187.0 | 3.94× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,196.9 | 3,340.1 | 3.95× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,476.5 | 626.5 | 3.95× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 863.1 | 217.9 | 3.96× faster |
| rad2deg | 1,024 elements | 1,755.5 | 442.3 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,732.5 | 3,206.0 | 3.97× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,840.5 | 1,720.0 | 3.98× faster |
| expand dims | 3 elements | 1,294.0 | 325.3 | 3.98× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,098.0 | 2,789.0 | 3.98× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,576.0 | 394.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,768.5 | 1,441.5 | 4.00× faster |
| expand dims | 1,024 elements | 1,301.7 | 325.1 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,305.0 | 575.5 | 4.01× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,107.0 | 1,023.0 | 4.01× faster |
| Arguments: searchsorted right | 8 elements | 954.7 | 237.8 | 4.01× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,651.0 | 1,655.5 | 4.02× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,886.0 | 1,463.0 | 4.02× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,147.3 | 284.9 | 4.03× faster |
| 2D vector addition | indexed row, tuple as right operand | 880.8 | 218.5 | 4.03× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 894.1 | 221.4 | 4.04× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,616.5 | 647.5 | 4.04× faster |
| 2D vector addition | indexed row, tuple as left operand | 895.5 | 221.3 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,873.5 | 3,174.0 | 4.06× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 892.5 | 219.9 | 4.06× faster |
| identity | 2 × 2 | 1,462.5 | 359.7 | 4.07× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,828.5 | 1,433.5 | 4.07× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,684.0 | 3,117.0 | 4.07× faster |
| broadcast shapes | 3 elements | 1,120.9 | 274.3 | 4.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,453.0 | 1,579.0 | 4.09× faster |
| tan | 1,024 elements | 8,163.1 | 1,997.2 | 4.09× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,327.5 | 1,057.5 | 4.09× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 910.3 | 222.4 | 4.09× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 894.8 | 218.3 | 4.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,370.5 | 1,065.5 | 4.10× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 898.8 | 219.1 | 4.10× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 908.3 | 221.1 | 4.11× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,704.7 | 2,359.7 | 4.11× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,062.0 | 1,470.5 | 4.12× faster |
| Array protocol: iter | 3 int64 elements | 574.7 | 139.3 | 4.13× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,173.3 | 284.3 | 4.13× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,162.9 | 281.7 | 4.13× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 907.8 | 219.8 | 4.13× faster |
| full | 3 elements | 690.6 | 167.1 | 4.13× faster |
| broadcast shapes | 1,024 elements | 1,132.1 | 273.9 | 4.13× faster |
| 3D vector addition | indexed row, tuple as left operand | 922.1 | 222.9 | 4.14× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 892.9 | 214.9 | 4.15× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,797.0 | 2,357.8 | 4.16× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,276.9 | 546.5 | 4.17× faster |
| bincount | 1,024 elements | 1,278.6 | 306.3 | 4.17× faster |
| linalg.det | 32 × 32 | 9,653.9 | 2,310.4 | 4.18× faster |
| deg2rad | 1,024 elements | 1,747.5 | 418.0 | 4.18× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 927.4 | 221.5 | 4.19× faster |
| determinant | 32 × 32 | 9,649.3 | 2,304.5 | 4.19× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,739.1 | 2,085.4 | 4.19× faster |
| radians | 1,024 elements | 1,759.4 | 419.4 | 4.20× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 926.7 | 220.7 | 4.20× faster |
| clip | 1,024 elements | 2,342.7 | 557.4 | 4.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,912.9 | 690.1 | 4.22× faster |
| 3D vector addition | indexed row, tuple as right operand | 931.0 | 220.2 | 4.23× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 918.0 | 216.9 | 4.23× faster |
| identity | 32 × 32 | 1,925.9 | 452.0 | 4.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,919.0 | 1,386.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,423.5 | 564.5 | 4.29× faster |
| repeat | 3 elements | 843.8 | 196.5 | 4.29× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,384.5 | 322.0 | 4.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,326.5 | 1,237.5 | 4.30× faster |
| ones | 1,024 elements | 1,101.6 | 255.9 | 4.30× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,365.5 | 549.5 | 4.30× faster |
| amax | 1,024 elements | 1,489.2 | 345.2 | 4.31× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,514.0 | 581.5 | 4.32× faster |
| broadcast to | 3 elements | 2,079.8 | 481.0 | 4.32× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,691.0 | 620.5 | 4.34× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,572.9 | 1,974.7 | 4.34× faster |
| broadcast to | 1,024 elements | 2,093.2 | 480.1 | 4.36× faster |
| positive | 1,024 elements | 826.6 | 189.5 | 4.36× faster |
| Array method: any | 1,024 elements | 1,409.7 | 322.8 | 4.37× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,816.5 | 641.9 | 4.39× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,256.5 | 514.0 | 4.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,265.5 | 1,197.0 | 4.40× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,523.0 | 573.0 | 4.40× faster |
| Output reuse: std | 512 × 3, float64 | 29,161.3 | 6,608.6 | 4.41× faster |
| Output reuse: sum | 512 × 3, float64 | 8,994.8 | 2,038.4 | 4.41× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 810.5 | 183.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,504.5 | 565.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,491.0 | 559.5 | 4.45× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,449.8 | 773.5 | 4.46× faster |
| interp | 1,024 elements | 7,260.5 | 1,627.6 | 4.46× faster |
| ravel multi index | 1,024 elements | 5,669.1 | 1,267.9 | 4.47× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,672.5 | 597.5 | 4.47× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,404.0 | 313.5 | 4.48× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,790.2 | 399.7 | 4.48× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,510.5 | 559.0 | 4.49× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,446.0 | 1,434.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,631.5 | 585.0 | 4.50× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,958.0 | 434.9 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,649.0 | 587.5 | 4.51× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,508.0 | 555.5 | 4.51× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,833.4 | 627.5 | 4.52× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,121.4 | 2,681.8 | 4.52× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,296.5 | 507.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,334.0 | 1,176.5 | 4.53× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,684.0 | 1,033.0 | 4.53× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,604.5 | 573.5 | 4.54× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,434.3 | 755.4 | 4.55× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,348.5 | 516.5 | 4.55× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,519.5 | 554.0 | 4.55× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,581.5 | 566.5 | 4.56× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,615.5 | 573.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,594.0 | 567.5 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,586.5 | 565.5 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,923.5 | 638.0 | 4.58× faster |
| ones like | 1,024 elements | 1,424.7 | 310.6 | 4.59× faster |
| where | 3 elements | 777.0 | 169.0 | 4.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,333.0 | 507.0 | 4.60× faster |
| vecdot | 3 elements | 717.2 | 155.8 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,531.5 | 1,200.5 | 4.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,823.5 | 1,046.5 | 4.61× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,687.5 | 583.0 | 4.61× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,448.0 | 531.0 | 4.61× faster |
| Output reuse: var | 512 × 3, float64 | 28,154.4 | 6,102.6 | 4.61× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,939.1 | 420.3 | 4.61× faster |
| 2D vector subtraction | existing row, tuple as left operand | 695.4 | 150.5 | 4.62× faster |
| 2D vector addition | existing row, tuple as left operand | 696.9 | 150.8 | 4.62× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 679.4 | 146.9 | 4.62× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,527.6 | 1,627.6 | 4.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,298.0 | 280.5 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,647.5 | 571.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,661.0 | 573.5 | 4.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,481.5 | 1,395.0 | 4.65× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,467.0 | 530.0 | 4.65× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,556.5 | 1,193.5 | 4.66× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,602.5 | 558.5 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,584.5 | 554.5 | 4.66× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,648.0 | 568.0 | 4.66× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,474.0 | 530.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,506.0 | 536.5 | 4.67× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,535.1 | 6,320.7 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,617.5 | 560.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,494.5 | 532.5 | 4.68× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,343.0 | 500.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,151.0 | 1,099.0 | 4.69× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,952.5 | 6,177.0 | 4.69× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,430.5 | 518.0 | 4.69× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 698.9 | 148.9 | 4.69× faster |
| 2D vector subtraction | existing row, tuple as right operand | 687.9 | 146.4 | 4.70× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,481.0 | 528.0 | 4.70× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,575.5 | 547.5 | 4.70× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 915.0 | 194.5 | 4.70× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,857.5 | 6,134.0 | 4.70× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,529.0 | 537.5 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,348.5 | 498.5 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,672.0 | 567.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,406.5 | 1,147.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,493.5 | 529.0 | 4.71× faster |
| 2D vector addition | existing row, tuple as right operand | 691.5 | 146.7 | 4.71× faster |
| Arguments: std correction | 512 × 3, float64 | 29,459.1 | 6,245.1 | 4.72× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,483.0 | 1,161.0 | 4.72× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,693.5 | 569.5 | 4.73× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,584.8 | 6,238.2 | 4.74× faster |
| matmul | 3 elements | 763.8 | 161.0 | 4.74× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,578.5 | 543.0 | 4.75× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 695.8 | 146.4 | 4.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,507.5 | 527.5 | 4.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,289.0 | 481.5 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,177.0 | 1,089.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,602.5 | 547.0 | 4.76× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,471.0 | 518.5 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,473.5 | 1,148.5 | 4.77× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 904.0 | 189.5 | 4.77× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 680.7 | 142.3 | 4.78× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,141.1 | 1,073.6 | 4.79× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,995.5 | 625.5 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,527.0 | 1,153.5 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,522.5 | 1,151.5 | 4.80× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 714.5 | 148.7 | 4.80× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 908.5 | 189.0 | 4.81× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,427.5 | 505.0 | 4.81× faster |
| Arguments: var correction | 512 × 3, float64 | 28,316.3 | 5,890.7 | 4.81× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,602.5 | 541.0 | 4.81× faster |
| 3D vector subtraction | existing row, tuple as left operand | 730.4 | 151.7 | 4.81× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,581.3 | 5,936.1 | 4.81× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,732.5 | 567.5 | 4.81× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,520.8 | 730.8 | 4.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,297.5 | 1,099.5 | 4.82× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,472.5 | 513.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,713.5 | 562.5 | 4.82× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,601.0 | 539.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,479.0 | 513.0 | 4.83× faster |
| unique: return index | 512 elements | 14,469.0 | 2,989.9 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,364.0 | 1,107.5 | 4.84× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,340.0 | 483.0 | 4.84× faster |
| 3D vector addition | existing row, tuple as left operand | 739.1 | 152.3 | 4.85× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 969.0 | 199.6 | 4.85× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,112.5 | 1,053.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,499.5 | 514.5 | 4.86× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,336.0 | 275.0 | 4.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,393.0 | 491.5 | 4.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,629.0 | 539.5 | 4.87× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,641.0 | 541.5 | 4.88× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 733.0 | 150.2 | 4.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,658.5 | 544.5 | 4.88× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,567.1 | 5,842.0 | 4.89× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,205.5 | 246.5 | 4.89× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,482.5 | 507.5 | 4.89× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,789.0 | 570.0 | 4.89× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,653.0 | 542.0 | 4.89× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,602.5 | 531.5 | 4.90× faster |
| 3D vector subtraction | existing row, tuple as right operand | 723.9 | 147.8 | 4.90× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,253.0 | 1,072.0 | 4.90× faster |
| 3D vector addition | existing row, tuple as right operand | 726.5 | 148.2 | 4.90× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,649.5 | 539.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,515.5 | 1,122.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,643.0 | 537.5 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,564.0 | 521.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,405.0 | 1,098.0 | 4.92× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 728.1 | 147.9 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,507.0 | 509.0 | 4.93× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,197.0 | 243.0 | 4.93× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,547.0 | 516.5 | 4.93× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,297.0 | 262.5 | 4.94× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,214.5 | 245.5 | 4.95× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,533.3 | 713.6 | 4.95× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 968.5 | 195.5 | 4.95× faster |
| Array protocol: repr | 1,024 int64 elements | 30,152.8 | 6,086.0 | 4.95× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,180.5 | 1,045.5 | 4.96× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,487.0 | 501.5 | 4.96× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,228.5 | 247.5 | 4.96× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 716.7 | 144.3 | 4.97× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,358.5 | 4,896.5 | 4.97× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,539.0 | 509.0 | 4.99× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,203.0 | 241.0 | 4.99× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,922.0 | 785.4 | 4.99× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,849.8 | 570.6 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,454.5 | 491.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,538.5 | 507.5 | 5.00× faster |
| interp.unordered | 1,024 elements | 61,444.5 | 12,268.8 | 5.01× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,359.5 | 271.0 | 5.02× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,602.0 | 518.5 | 5.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,209.5 | 241.0 | 5.02× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,699.0 | 537.5 | 5.02× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,571.5 | 512.0 | 5.02× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,594.5 | 516.0 | 5.03× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,718.3 | 540.5 | 5.03× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,266.5 | 1,046.5 | 5.03× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,314.0 | 459.5 | 5.04× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,614.5 | 518.5 | 5.04× faster |
| outer | 3 elements | 1,756.3 | 348.3 | 5.04× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,345.0 | 464.5 | 5.05× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 70,717.9 | 14,005.7 | 5.05× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,734.4 | 540.0 | 5.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,220.5 | 1,027.0 | 5.08× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,615.0 | 513.5 | 5.09× faster |
| split | 1,024 elements | 6,390.5 | 1,254.7 | 5.09× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,577.0 | 505.5 | 5.10× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,889.5 | 958.0 | 5.10× faster |
| array split | 1,024 elements | 5,888.0 | 1,153.1 | 5.11× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,239.0 | 242.5 | 5.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,358.0 | 1,048.0 | 5.11× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,664.0 | 521.0 | 5.11× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,687.5 | 525.5 | 5.11× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,028.0 | 201.0 | 5.11× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,564.0 | 500.5 | 5.12× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,603.5 | 507.5 | 5.13× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,429.1 | 1,834.0 | 5.14× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,209.0 | 234.5 | 5.16× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,212.7 | 5,080.4 | 5.16× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,608.5 | 505.5 | 5.16× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,695.5 | 522.0 | 5.16× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,208.5 | 234.0 | 5.16× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,358.5 | 456.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,568.5 | 495.0 | 5.19× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,663.0 | 513.0 | 5.19× faster |
| meshgrid | two 3-element vectors | 10,277.0 | 1,979.7 | 5.19× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,970.0 | 4,796.5 | 5.21× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,454.0 | 471.0 | 5.21× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,699.5 | 517.0 | 5.22× faster |
| searchsorted | 3 elements | 872.1 | 166.8 | 5.23× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,012.0 | 193.5 | 5.23× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,377.5 | 263.0 | 5.24× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,655.0 | 504.5 | 5.26× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,734.0 | 519.5 | 5.26× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,770.0 | 525.5 | 5.27× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,636.0 | 500.0 | 5.27× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,735.5 | 518.5 | 5.28× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,663.0 | 503.0 | 5.29× faster |
| arctan2 | 1,024 elements | 16,649.2 | 3,136.0 | 5.31× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,539.5 | 477.5 | 5.32× faster |
| zeros like: dtype=bool | 8 elements | 1,077.4 | 202.4 | 5.32× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,456.0 | 461.0 | 5.33× faster |
| integer operator.matmul | 3 elements, int64 | 748.0 | 140.3 | 5.33× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,371.6 | 257.0 | 5.34× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,558.0 | 477.5 | 5.36× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,668.0 | 498.0 | 5.36× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,435.2 | 1,014.5 | 5.36× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,708.5 | 505.5 | 5.36× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,125.2 | 769.4 | 5.36× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,469.5 | 460.5 | 5.36× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,652.5 | 494.0 | 5.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,455.0 | 456.5 | 5.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,486.0 | 462.0 | 5.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,533.5 | 470.0 | 5.39× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,795.0 | 518.5 | 5.39× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,613.0 | 484.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,459.5 | 455.5 | 5.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,079.5 | 1,124.0 | 5.41× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,702.5 | 499.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,732.5 | 504.0 | 5.42× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,189.0 | 7,589.5 | 5.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,090.0 | 1,121.5 | 5.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,664.0 | 490.0 | 5.44× faster |
| array split | 3 elements | 5,026.9 | 924.6 | 5.44× faster |
| sinh | 1,024 elements | 13,928.3 | 2,546.6 | 5.47× faster |
| Output reuse: mean | 512 × 3, float64 | 11,362.3 | 2,077.2 | 5.47× faster |
| split | 3 elements | 5,600.2 | 1,022.5 | 5.48× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,921.5 | 897.5 | 5.48× faster |
| array | 1,024 elements | 30,307.6 | 5,521.3 | 5.49× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,028.2 | 1,825.6 | 5.49× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,425.9 | 441.6 | 5.49× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,051.0 | 1,100.5 | 5.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 472.0 | 5.51× faster |
| Array method: mean | 1,024 elements | 2,367.6 | 429.8 | 5.51× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,703.2 | 1,574.1 | 5.53× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,752.3 | 497.0 | 5.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,121.0 | 1,101.0 | 5.56× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,443.0 | 438.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,706.5 | 841.5 | 5.59× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,402.5 | 427.5 | 5.62× faster |
| argsort | 3 elements, non-monotonic | 1,136.4 | 201.4 | 5.64× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,584.5 | 455.0 | 5.68× faster |
| Array method: sum | 3 elements | 590.2 | 103.4 | 5.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,408.0 | 421.5 | 5.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,688.5 | 470.5 | 5.71× faster |
| zeros like: dtype=float | 8 elements | 1,075.3 | 188.1 | 5.72× faster |
| Array method: all | 3 elements | 1,007.3 | 176.2 | 5.72× faster |
| around | 3 elements | 1,010.7 | 176.7 | 5.72× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,865.0 | 7,139.0 | 5.72× faster |
| zeros like: dtype=bool | 512 elements | 1,148.6 | 200.5 | 5.73× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,458.0 | 428.0 | 5.74× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,687.0 | 466.0 | 5.77× faster |
| zeros like: dtype=float | 512 elements | 1,291.1 | 223.8 | 5.77× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,637.0 | 457.0 | 5.77× faster |
| interp.periodic | 3 elements | 8,930.7 | 1,544.8 | 5.78× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,305.5 | 571.0 | 5.79× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,115.5 | 3,644.2 | 5.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,566.0 | 442.0 | 5.81× faster |
| zeros like: dtype=int | 8 elements | 1,082.4 | 186.2 | 5.81× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,470.5 | 422.5 | 5.85× faster |
| Arguments: interp period | 8 elements | 9,477.0 | 1,617.4 | 5.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,956.5 | 843.5 | 5.88× faster |
| inner | 3 elements | 698.7 | 118.8 | 5.88× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,508.0 | 424.0 | 5.92× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,222.7 | 11,361.0 | 5.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,431.0 | 408.0 | 5.96× faster |
| hstack | 3 elements | 1,223.0 | 204.5 | 5.98× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,663.5 | 443.0 | 6.01× faster |
| argmax | 3 elements | 904.3 | 150.4 | 6.01× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,680.0 | 445.5 | 6.02× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,655.0 | 441.0 | 6.02× faster |
| isclose | 1,024 elements | 16,984.0 | 2,815.4 | 6.03× faster |
| zeros like: dtype=int | 512 elements | 1,326.4 | 219.8 | 6.03× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,734.3 | 3,933.0 | 6.03× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,259.3 | 866.6 | 6.07× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,462.0 | 405.5 | 6.07× faster |
| argmin | 3 elements | 904.7 | 148.9 | 6.08× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,507.5 | 410.0 | 6.12× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,844.5 | 789.0 | 6.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,519.5 | 410.0 | 6.15× faster |
| tile | 1,024 elements | 2,738.1 | 444.8 | 6.16× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,521.0 | 406.5 | 6.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,685.0 | 590.0 | 6.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,599.5 | 414.5 | 6.27× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,376.3 | 2,921.8 | 6.29× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,927.8 | 5,871.2 | 6.29× faster |
| 2D vector cross product | pre-existing rows | 445.5 | 70.6 | 6.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,783.0 | 599.0 | 6.32× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,991.8 | 472.6 | 6.33× faster |
| ones like | 3 elements | 1,027.8 | 162.3 | 6.33× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,065.2 | 2,060.1 | 6.34× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,801.5 | 596.5 | 6.37× faster |
| operator.matmul | 3 elements | 833.8 | 129.3 | 6.45× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,454.5 | 379.0 | 6.48× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,435.5 | 375.5 | 6.49× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,773.6 | 9,484.5 | 6.51× faster |
| Array method: mean | 3 elements | 1,948.5 | 297.4 | 6.55× faster |
| in-place bitwise xor | 3 elements | 920.5 | 140.0 | 6.58× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,250.4 | 945.7 | 6.61× faster |
| ptp | 3 elements | 2,008.9 | 303.7 | 6.61× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,276.4 | 645.5 | 6.62× faster |
| in-place left shift | 3 elements | 943.5 | 142.0 | 6.64× faster |
| in-place bitwise and | 3 elements | 932.0 | 140.0 | 6.66× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,024.6 | 9,430.2 | 6.68× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,396.1 | 356.9 | 6.71× faster |
| in-place bitwise or | 3 elements | 927.5 | 138.0 | 6.72× faster |
| sum | 1,024 elements | 1,587.8 | 234.3 | 6.78× faster |
| in-place right shift | 3 elements | 971.0 | 143.0 | 6.79× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,682.5 | 246.4 | 6.83× faster |
| linspace | 1,024 elements | 5,169.0 | 755.0 | 6.85× faster |
| indices | 2 × 2 | 2,174.4 | 317.5 | 6.85× faster |
| Output reuse: all | 512 × 3, float64 | 8,451.7 | 1,233.4 | 6.85× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,057.8 | 1,321.2 | 6.86× faster |
| zeros like | 1,024 elements | 1,226.8 | 178.8 | 6.86× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,711.9 | 244.8 | 6.99× faster |
| Output reuse: amin | 512 × 3, float64 | 19,046.2 | 2,713.9 | 7.02× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,351.0 | 1,611.0 | 7.05× faster |
| round | 3 elements | 925.1 | 131.0 | 7.06× faster |
| std | 1,024 elements | 10,870.9 | 1,537.2 | 7.07× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,948.4 | 275.3 | 7.08× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,370.1 | 616.6 | 7.09× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,884.1 | 2,776.5 | 7.16× faster |
| Output reuse: sum | 8 × 3, float64 | 1,923.3 | 267.3 | 7.20× faster |
| isneginf | 3 elements | 1,240.4 | 171.8 | 7.22× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,414.5 | 333.5 | 7.24× faster |
| cumsum | 3 elements | 1,323.0 | 182.7 | 7.24× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,329.2 | 595.7 | 7.27× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,467.5 | 201.0 | 7.30× faster |
| linspace: dtype=int64 | 8 samples | 5,673.1 | 774.0 | 7.33× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,832.7 | 248.0 | 7.39× faster |
| nansum | 1,024 elements, finite/NaN | 7,344.6 | 991.8 | 7.41× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,214.6 | 163.9 | 7.41× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,453.0 | 330.5 | 7.42× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,963.0 | 398.0 | 7.44× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,401.5 | 322.5 | 7.45× faster |
| ones | 3 elements | 810.4 | 107.8 | 7.52× faster |
| random.uniform | 3 elements | 1,664.4 | 219.6 | 7.58× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,665.5 | 351.0 | 7.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,401.0 | 313.0 | 7.67× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,353.7 | 566.8 | 7.68× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,518.0 | 327.5 | 7.69× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,519.5 | 327.0 | 7.70× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,483.0 | 322.0 | 7.71× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,971.7 | 2,568.5 | 7.78× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,690.4 | 215.6 | 7.84× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,676.0 | 341.0 | 7.85× faster |
| Output reuse: prod | 8 × 3, float64 | 1,891.2 | 240.7 | 7.86× faster |
| diagflat | 32 elements | 4,210.7 | 535.4 | 7.86× faster |
| zeros like | 3 elements | 936.7 | 118.5 | 7.90× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,618.5 | 330.0 | 7.93× faster |
| any | 3 elements | 1,694.7 | 213.1 | 7.95× faster |
| dot | 3 elements | 555.7 | 69.2 | 8.03× faster |
| 2D vector dot product | pre-existing rows | 555.2 | 69.0 | 8.05× faster |
| clip | 3 elements | 1,799.0 | 223.3 | 8.06× faster |
| 3D vector dot product | pre-existing rows | 559.2 | 69.3 | 8.07× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,461.5 | 303.5 | 8.11× faster |
| Output reuse: amin | 8 × 3, float64 | 2,158.9 | 265.1 | 8.14× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,595.0 | 3,972.0 | 8.21× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,968.4 | 603.7 | 8.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,584.5 | 1,889.0 | 8.25× faster |
| Arguments: unique options | 512 elements | 31,604.4 | 3,829.8 | 8.25× faster |
| diagflat | 3 elements | 3,612.0 | 437.1 | 8.26× faster |
| Output reuse: amax | 512 × 3, float64 | 19,108.6 | 2,304.9 | 8.29× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,319.5 | 1,846.5 | 8.30× faster |
| Output reuse: all | 8 × 3, float64 | 2,001.9 | 240.7 | 8.32× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,456.3 | 174.9 | 8.33× faster |
| Output reuse: amax | 8 × 3, float64 | 2,200.8 | 261.5 | 8.42× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,283.5 | 1,802.5 | 8.48× faster |
| prod | 3 elements | 1,266.3 | 148.7 | 8.52× faster |
| unique: return index | 8 elements | 4,730.4 | 555.2 | 8.52× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,504.0 | 292.5 | 8.56× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,335.5 | 2,370.4 | 8.58× faster |
| Output reuse: any | 8 × 3, float64 | 1,979.2 | 230.4 | 8.59× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,338.5 | 1,778.0 | 8.63× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,472.0 | 286.5 | 8.63× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,634.7 | 188.5 | 8.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,343.0 | 1,765.5 | 8.69× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,040.0 | 3,224.5 | 8.70× faster |
| mean | 1,024 elements | 2,660.9 | 305.9 | 8.70× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,703.0 | 310.0 | 8.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,577.0 | 1,774.5 | 8.78× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,101.6 | 576.3 | 8.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,463.0 | 278.0 | 8.86× faster |
| linalg.det | 3 × 3 | 2,336.6 | 260.5 | 8.97× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,568.7 | 620.2 | 8.98× faster |
| isposinf | 3 elements | 1,562.7 | 173.8 | 8.99× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,914.2 | 541.0 | 9.08× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,350.5 | 3,331.0 | 9.11× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,235.8 | 2,216.1 | 9.13× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,277.1 | 2,217.9 | 9.14× faster |
| determinant | 3 × 3 | 2,385.5 | 260.8 | 9.15× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,064.4 | 2,297.9 | 9.17× faster |
| squared length | 3 elements | 600.6 | 64.9 | 9.25× faster |
| cumprod | 3 elements | 1,286.2 | 138.1 | 9.31× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,556.1 | 166.0 | 9.37× faster |
| 3D vector squared length | pre-existing rows | 609.0 | 64.5 | 9.44× faster |
| linspace: dtype=bool | 8 samples | 5,220.4 | 551.4 | 9.47× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,865.3 | 196.5 | 9.49× faster |
| 2D vector squared length | pre-existing rows | 610.2 | 64.2 | 9.50× faster |
| linspace: dtype=float64 | 8 samples | 4,936.1 | 517.7 | 9.53× faster |
| any | 1,024 elements | 2,044.6 | 212.5 | 9.62× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 62,811.0 | 6,486.9 | 9.68× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,117.9 | 517.0 | 9.90× faster |
| Output reuse: prod | 512 × 3, float64 | 8,775.6 | 876.1 | 10.02× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,764.0 | 6,426.2 | 10.08× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,885.4 | 181.8 | 10.37× faster |
| linspace: endpoint=False | 8 samples | 4,115.0 | 394.1 | 10.44× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,670.9 | 5,743.6 | 10.56× faster |
| allclose | 1,024 elements | 19,151.3 | 1,811.9 | 10.57× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,806.4 | 6,509.3 | 10.57× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,759.7 | 5,731.1 | 10.60× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,077.6 | 192.0 | 10.82× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,036.8 | 5,786.6 | 10.89× faster |
| linspace: retstep=True | 8 samples | 4,530.5 | 413.8 | 10.95× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,497.4 | 5,704.4 | 10.96× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,166.2 | 5,758.5 | 10.97× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 71,369.3 | 6,465.3 | 11.04× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,950.9 | 267.3 | 11.04× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,329.9 | 573.2 | 11.04× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,856.4 | 258.1 | 11.07× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,011.7 | 271.6 | 11.09× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,886.6 | 346.2 | 11.23× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,949.4 | 341.7 | 11.56× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 67,232.0 | 5,753.1 | 11.69× faster |
| tile | 3 elements | 2,319.9 | 197.9 | 11.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,525.0 | 1,068.0 | 11.73× faster |
| amax | 3 elements | 1,290.8 | 109.4 | 11.80× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 67,580.9 | 5,715.9 | 11.82× faster |
| amin | 3 elements | 1,300.5 | 109.6 | 11.87× faster |
| nansum | 3 elements, finite/NaN | 3,476.9 | 290.6 | 11.96× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,910.0 | 1,325.4 | 12.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,618.0 | 1,047.5 | 12.05× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,445.0 | 1,030.5 | 12.08× faster |
| sum | 3 elements | 1,323.6 | 108.0 | 12.26× faster |
| roll | 1,024 elements | 6,255.1 | 508.7 | 12.30× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,983.5 | 2,357.0 | 12.30× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,071.5 | 2,170.5 | 12.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,333.5 | 981.5 | 12.57× faster |
| mean | 3 elements | 2,272.9 | 180.4 | 12.60× faster |
| argwhere | 3 elements | 1,885.5 | 145.8 | 12.93× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,441.0 | 1,025.0 | 13.11× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,383.5 | 1,016.0 | 13.17× faster |
| linalg.norm | 3 elements | 1,048.6 | 79.4 | 13.21× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 75,721.1 | 5,683.9 | 13.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,336.5 | 992.0 | 13.44× faster |
| Output reuse: any | 512 × 3, float64 | 7,605.8 | 564.8 | 13.47× faster |
| unique: axis=0, return counts | 512 × 2 | 195,821.9 | 14,473.3 | 13.53× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,027.1 | 220.1 | 13.75× faster |
| 3D vector length (norm) | pre-existing rows | 1,104.1 | 79.8 | 13.84× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,488.0 | 973.5 | 13.86× faster |
| 2D vector length (norm) | pre-existing rows | 1,102.6 | 79.1 | 13.94× faster |
| all | 3 elements | 1,747.1 | 125.3 | 13.94× faster |
| random.seed | seed value | 1,387.1 | 97.9 | 14.17× faster |
| unique: axis=0, return index | 512 × 2 | 205,401.4 | 14,384.3 | 14.28× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,464.6 | 18,775.0 | 14.46× faster |
| unravel index | 1,024 elements | 15,385.5 | 1,059.7 | 14.52× faster |
| Output reuse: mean | 8 × 3, float64 | 3,912.4 | 269.4 | 14.52× faster |
| 2D vector distance | pre-existing rows | 1,620.1 | 111.3 | 14.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,879.5 | 335.0 | 14.57× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,765.0 | 326.5 | 14.59× faster |
| distance | 3 elements | 1,628.4 | 111.4 | 14.62× faster |
| 3D vector distance | pre-existing rows | 1,647.2 | 112.2 | 14.68× faster |
| random.randint | 3 elements | 4,095.8 | 272.3 | 15.04× faster |
| 2D vector squared distance | pre-existing rows | 1,079.1 | 71.7 | 15.05× faster |
| roll | 3 elements | 5,636.0 | 369.4 | 15.26× faster |
| 3D vector squared distance | pre-existing rows | 1,100.3 | 72.1 | 15.26× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,062.0 | 783.5 | 15.40× faster |
| squared distance | 3 elements | 1,117.1 | 72.5 | 15.41× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,933.0 | 14,834.9 | 15.43× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,616.1 | 168.6 | 15.52× faster |
| linspace | 3 elements | 4,013.4 | 253.0 | 15.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,086.0 | 760.0 | 15.90× faster |
| normalize | 3 elements | 1,833.2 | 115.1 | 15.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,025.0 | 747.0 | 16.10× faster |
| 3D vector normalization | pre-existing rows | 1,928.5 | 116.0 | 16.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,696.5 | 702.5 | 16.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,602.5 | 740.5 | 17.02× faster |
| 2D vector normalization | pre-existing rows | 1,947.7 | 114.1 | 17.07× faster |
| Output reuse: var | 8 × 3, float64 | 9,533.4 | 556.4 | 17.13× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,254.0 | 3,544.2 | 17.28× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,273.7 | 3,503.9 | 17.49× faster |
| Output reuse: std | 8 × 3, float64 | 10,197.0 | 582.6 | 17.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,299.8 | 187.2 | 17.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,693.5 | 720.0 | 17.63× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,852.5 | 837.9 | 17.73× faster |
| nanmin | 3 elements, finite/NaN | 2,453.5 | 138.4 | 17.73× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,726.9 | 262.7 | 17.99× faster |
| nanmax | 3 elements, finite/NaN | 2,473.2 | 137.0 | 18.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,533.5 | 693.0 | 18.09× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,805.0 | 699.5 | 18.31× faster |
| unique: return counts | 8 elements | 9,033.8 | 490.9 | 18.40× faster |
| Arguments: unique equal nan | 8 elements | 8,576.9 | 461.2 | 18.60× faster |
| mean function: out | 512 × 4 × 3, float64 | 64,916.6 | 3,463.5 | 18.74× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 65,443.5 | 3,444.3 | 19.00× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,929.3 | 484.9 | 20.48× faster |
| sum function: out | 512 × 4 × 3, float64 | 60,075.6 | 2,840.7 | 21.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,248.0 | 524.5 | 21.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,888.0 | 506.5 | 21.50× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,433.3 | 472.9 | 22.06× faster |
| Array protocol: contains | 3 int64 elements | 1,514.9 | 67.6 | 22.41× faster |
| Arguments: var correction | 8 × 3, float64 | 9,948.4 | 437.6 | 22.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,882.0 | 471.5 | 23.08× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,302.0 | 788.5 | 23.21× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,524.0 | 490.5 | 23.49× faster |
| Arguments: unique options | 8 elements | 18,049.5 | 766.5 | 23.55× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,929.9 | 418.5 | 23.73× faster |
| Arguments: std correction | 8 × 3, float64 | 10,396.4 | 429.9 | 24.18× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,424.8 | 425.7 | 24.49× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,322.5 | 493.0 | 24.99× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,586.5 | 494.5 | 25.45× faster |
| isclose | 3 elements | 13,092.8 | 510.0 | 25.67× faster |
| unique | 3 elements | 6,889.0 | 268.3 | 25.68× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,182.0 | 514.5 | 27.56× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,065.0 | 505.0 | 27.85× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,108.0 | 1,991.7 | 29.18× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,619.3 | 1,976.2 | 29.66× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 60,763.7 | 1,921.2 | 31.63× faster |
| std | 3 elements | 9,179.3 | 287.3 | 31.95× faster |
| allclose | 3 elements | 14,986.1 | 350.9 | 42.71× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,203.2 | 862.0 | 48.96× faster |
| unique: axis=0, return index | 8 × 2 | 32,768.7 | 654.0 | 50.11× faster |
| unique: axis=0, return counts | 8 × 2 | 39,191.0 | 664.3 | 59.00× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,686.4 | 874.5 | 59.10× faster |
| 3D vector cross product | pre-existing rows | 14,503.3 | 122.2 | 118.68× faster |
| cross | 3 elements | 14,620.1 | 123.0 | 118.86× faster |
| Array protocol: repr | 3 int64 elements | 19,593.0 | 101.3 | 193.42× faster |
| coplanar | 4 points | 20,294.1 | 68.9 | 294.54× faster |
| coplanar | 1,024 points | 1,097,863.5 | 1,704.9 | 643.95× faster |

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

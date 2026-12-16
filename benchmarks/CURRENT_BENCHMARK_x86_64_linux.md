# nvarray full benchmark (x86_64, linux)

**2026-12-16 02:37 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1976/1997**
Median nvarray vs NumPy: **2.79× faster** · Average nvarray vs NumPy: **4.61× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,168.0 | 7,576.0 | 1.23× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,143.0 | 7,542.0 | 1.23× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,633.5 | 21,156.5 | 1.08× slower |
| minimum **NumPy wins** | 1,024 elements | 684.0 | 728.4 | 1.06× slower |
| integer maximum **NumPy wins** | 1,024 elements, int64 | 643.2 | 681.9 | 1.06× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 606.7 | 639.1 | 1.05× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 607.0 | 639.4 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 84.2 | 88.6 | 1.05× slower |
| integer minimum **NumPy wins** | 1,024 elements, int64 | 648.0 | 681.0 | 1.05× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 47.5 | 49.7 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 84.3 | 88.2 | 1.05× slower |
| unique **NumPy wins** | 1,024 elements | 10,421.0 | 10,894.2 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 83.6 | 87.3 | 1.04× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,927.5 | 18,702.5 | 1.04× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,013.0 | 18,719.5 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 83.5 | 86.5 | 1.04× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,754.5 | 18,368.0 | 1.03× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,957.0 | 20,637.5 | 1.03× slower |
| integer operator.absolute **NumPy wins** | 1,024 elements, int64 | 618.8 | 632.7 | 1.02× slower |
| linalg.norm **NumPy wins** | 1,024 elements | 1,138.6 | 1,143.7 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.0 | 47.1 | 1.00× slower |
| Output reuse: arctan | 8 × 3, float64 | 514.4 | 511.8 | 1.01× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,457.5 | 18,311.5 | 1.01× faster |
| Output reuse: arcsin | 8 × 3, float64 | 520.4 | 512.6 | 1.02× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,467.5 | 18,132.5 | 1.02× faster |
| pow | 1,024 elements | 16,746.3 | 16,367.0 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 25,048.3 | 24,471.7 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,626.9 | 22,027.3 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,337.5 | 27,548.0 | 1.03× faster |
| power | 1,024 elements | 16,898.3 | 16,351.0 | 1.03× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,891.0 | 3,757.2 | 1.04× faster |
| Output reuse: trunc | 512 × 3, float64 | 755.5 | 729.2 | 1.04× faster |
| divmod | 1,024 elements | 10,184.4 | 9,821.7 | 1.04× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,420.8 | 8,106.9 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 71,205.3 | 68,053.1 | 1.05× faster |
| integer mod | 1,024 elements, int64 | 8,484.8 | 8,103.9 | 1.05× faster |
| integer remainder | 1,024 elements, int64 | 8,486.0 | 8,103.8 | 1.05× faster |
| fmin | 1,024 elements | 748.9 | 712.3 | 1.05× faster |
| fmin.different | 1,024 elements | 707.9 | 670.6 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 64,465.4 | 60,537.0 | 1.06× faster |
| in-place mod | 1,024 elements | 9,020.5 | 8,429.0 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,786.9 | 12,823.7 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 217.7 | 202.4 | 1.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,594.5 | 20,072.0 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,451.5 | 7,853.5 | 1.08× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.5 | 129.0 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,776.0 | 8,092.0 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,699.0 | 2,486.8 | 1.09× faster |
| Array method: tolist | 3 elements | 125.1 | 114.9 | 1.09× faster |
| Output reuse: square | 512 × 3, float64 | 742.4 | 680.5 | 1.09× faster |
| trunc | 1,024 elements | 646.4 | 590.2 | 1.10× faster |
| pow | 3 elements | 410.0 | 371.0 | 1.11× faster |
| normalize | 1,024 elements | 2,809.3 | 2,541.1 | 1.11× faster |
| power | 3 elements | 410.5 | 371.2 | 1.11× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,352.2 | 2,126.3 | 1.11× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 868.0 | 784.5 | 1.11× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,693.4 | 15,892.3 | 1.11× faster |
| mod | 1,024 elements | 8,049.6 | 7,224.1 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 862.5 | 771.5 | 1.12× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,931.5 | 3,503.0 | 1.12× faster |
| logical and | 1,024 elements | 1,587.8 | 1,398.2 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 176.6 | 155.1 | 1.14× faster |
| floor divide | 1,024 elements | 8,995.1 | 7,884.4 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.2 | 120.2 | 1.14× faster |
| Array method: transpose | 1,024 elements | 239.4 | 208.7 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 138.4 | 120.4 | 1.15× faster |
| Output reuse: degrees | 8 × 3, float64 | 397.2 | 345.4 | 1.15× faster |
| mod | 3 elements | 388.7 | 334.8 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 140.8 | 121.2 | 1.16× faster |
| remainder | 3 elements | 389.2 | 334.5 | 1.16× faster |
| Output reuse: signbit | 512 × 3, float64 | 596.2 | 511.8 | 1.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,401.5 | 7,206.5 | 1.17× faster |
| remainder | 1,024 elements | 8,436.4 | 7,226.7 | 1.17× faster |
| Array method: transpose | 3 elements | 239.8 | 205.2 | 1.17× faster |
| maximum | 1,024 elements | 691.2 | 587.7 | 1.18× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,584.9 | 1,346.3 | 1.18× faster |
| fmax | 1,024 elements | 745.9 | 632.5 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 141.4 | 119.6 | 1.18× faster |
| around.decimals | 1,024 elements | 3,580.5 | 3,000.0 | 1.19× faster |
| subtract | 1,024 elements | 655.8 | 549.3 | 1.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,769.0 | 1,480.0 | 1.20× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,436.5 | 3,705.5 | 1.20× faster |
| trunc | 3 elements | 377.6 | 314.4 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,799.0 | 7,316.0 | 1.20× faster |
| isnan | 1,024 elements | 573.9 | 476.1 | 1.21× faster |
| logical xor | 1,024 elements | 1,589.4 | 1,314.5 | 1.21× faster |
| Array protocol: reversed | 3 int64 elements | 300.2 | 247.8 | 1.21× faster |
| square | 3 elements | 371.2 | 305.7 | 1.21× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,429.5 | 1,176.4 | 1.22× faster |
| round.decimals | 1,024 elements | 3,645.4 | 2,992.5 | 1.22× faster |
| Array method: tobytes | 3 elements | 107.1 | 87.9 | 1.22× faster |
| Array method: astype | 1,024 elements | 797.3 | 652.7 | 1.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,291.0 | 3,508.0 | 1.22× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 778.3 | 636.2 | 1.22× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 517.6 | 420.6 | 1.23× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,448.0 | 1,970.5 | 1.24× faster |
| bitwise and | 1,024 elements | 678.5 | 545.1 | 1.24× faster |
| logical not | 1,024 elements | 1,063.7 | 852.8 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,116.6 | 2,488.0 | 1.25× faster |
| Output reuse: square | 8 × 3, float64 | 381.4 | 304.1 | 1.25× faster |
| floor divide | 3 elements | 392.3 | 311.5 | 1.26× faster |
| multiply | 1,024 elements | 830.9 | 658.0 | 1.26× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,091.2 | 863.7 | 1.26× faster |
| Output reuse: trunc | 8 × 3, float64 | 386.8 | 305.9 | 1.26× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,993.0 | 3,153.0 | 1.27× faster |
| Output reuse: rint | 512 × 3, float64 | 737.1 | 580.0 | 1.27× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 686.3 | 538.5 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,534.4 | 9,810.2 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,611.0 | 51,326.6 | 1.28× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,314.8 | 1,027.9 | 1.28× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,217.5 | 2,510.5 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,269.6 | 45,426.4 | 1.28× faster |
| count nonzero | 1,024 elements | 789.4 | 612.8 | 1.29× faster |
| Output reuse: ceil | 512 × 3, float64 | 748.7 | 581.2 | 1.29× faster |
| Output reuse: round | 512 × 3, float64 | 1,346.2 | 1,041.5 | 1.29× faster |
| Output reuse: floor | 512 × 3, float64 | 755.3 | 583.1 | 1.30× faster |
| divide | 1,024 elements | 940.4 | 724.1 | 1.30× faster |
| square | 1,024 elements | 629.1 | 482.9 | 1.30× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 919.5 | 705.5 | 1.30× faster |
| true divide | 1,024 elements | 941.7 | 721.1 | 1.31× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,277.2 | 977.1 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,787.0 | 9,748.1 | 1.31× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 905.0 | 689.0 | 1.31× faster |
| sign | 1,024 elements | 1,188.4 | 901.5 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,761.7 | 9,609.2 | 1.33× faster |
| Output reuse: divide | 512 × 3, float64 | 1,419.0 | 1,067.6 | 1.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,189.5 | 3,148.5 | 1.33× faster |
| Array method: reshape | 1,024 elements | 207.5 | 155.8 | 1.33× faster |
| signbit | 1,024 elements | 539.3 | 403.5 | 1.34× faster |
| sqrt | 1,024 elements | 1,150.8 | 860.8 | 1.34× faster |
| rint | 1,024 elements | 620.7 | 460.4 | 1.35× faster |
| Output reuse: add | 512 × 3, float64 | 934.0 | 692.4 | 1.35× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 989.5 | 730.5 | 1.35× faster |
| isfinite | 1,024 elements | 607.4 | 446.9 | 1.36× faster |
| Output reuse: arccos | 8 × 3, float64 | 524.0 | 383.5 | 1.37× faster |
| Arguments: astype copy | 512 × 3, float64 | 159.9 | 116.9 | 1.37× faster |
| Output reuse: isnan | 512 × 3, float64 | 635.0 | 462.6 | 1.37× faster |
| Arguments: astype dtype | 8 × 3, float64 | 382.8 | 277.7 | 1.38× faster |
| Arguments: astype copy | 8 × 3, float64 | 158.4 | 114.8 | 1.38× faster |
| Output reuse: cos | 8 × 3, float64 | 520.7 | 377.2 | 1.38× faster |
| Arguments: bincount weights | 512 elements | 1,105.6 | 800.0 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,720.0 | 14,988.5 | 1.38× faster |
| ceil | 1,024 elements | 599.3 | 431.7 | 1.39× faster |
| integer multiply | 1,024 elements, int64 | 778.7 | 559.5 | 1.39× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,625.0 | 1,167.0 | 1.39× faster |
| floor | 1,024 elements | 602.2 | 432.1 | 1.39× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 960.0 | 688.5 | 1.39× faster |
| Output reuse: floor divide | 8 × 3, float64 | 796.5 | 569.8 | 1.40× faster |
| squeeze | 1 × 3 | 282.4 | 201.8 | 1.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,487.5 | 15,325.5 | 1.40× faster |
| frombuffer.writable | 3 elements | 234.0 | 166.7 | 1.40× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,105.0 | 786.5 | 1.40× faster |
| Array method: ravel | 1,024 elements | 139.8 | 99.3 | 1.41× faster |
| Array method: ravel | 3 elements | 139.8 | 99.2 | 1.41× faster |
| Output reuse: sinh | 8 × 3, float64 | 723.0 | 512.8 | 1.41× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,488.2 | 1,054.6 | 1.41× faster |
| hypot | 1,024 elements | 9,109.0 | 6,452.8 | 1.41× faster |
| Output reuse: sin | 8 × 3, float64 | 540.7 | 381.6 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,578.5 | 2,521.0 | 1.42× faster |
| Output reuse: power | 8 × 3, float64 | 983.2 | 690.8 | 1.42× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,021.5 | 3,518.5 | 1.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,639.0 | 2,544.5 | 1.43× faster |
| frombuffer.writable | 1,024 elements | 239.5 | 167.2 | 1.43× faster |
| Output reuse: tan | 8 × 3, float64 | 544.3 | 379.3 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,260.0 | 877.0 | 1.44× faster |
| integer negative | 1,024 elements, int64 | 508.5 | 353.9 | 1.44× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 544.3 | 378.6 | 1.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,068.5 | 3,519.5 | 1.44× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,050.8 | 728.6 | 1.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,648.5 | 2,523.0 | 1.45× faster |
| Array method: prod | 1,024 elements | 1,727.4 | 1,193.7 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,632.0 | 3,182.0 | 1.46× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,361.0 | 15,325.0 | 1.46× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,532.5 | 14,723.5 | 1.46× faster |
| add | 1,024 elements | 794.6 | 542.3 | 1.47× faster |
| atleast 1d | 1,024 elements | 243.1 | 165.9 | 1.47× faster |
| atleast 1d | 3 elements | 243.4 | 165.7 | 1.47× faster |
| operator.floordiv | 1,024 elements | 8,297.1 | 5,648.2 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,719.0 | 3,889.0 | 1.47× faster |
| concatenate | 1,024 elements | 1,008.0 | 683.8 | 1.47× faster |
| Output reuse: isinf | 512 × 3, float64 | 662.2 | 448.7 | 1.48× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,717.0 | 2,518.5 | 1.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,285.5 | 2,899.0 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 8,358.0 | 5,650.4 | 1.48× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,717.0 | 2,510.5 | 1.48× faster |
| sqrt out | 512 elements | 775.9 | 523.5 | 1.48× faster |
| float64 | scalar 1,024 | 134.3 | 90.6 | 1.48× faster |
| zeros | 1,024 elements | 284.5 | 191.5 | 1.49× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,621.5 | 5,792.0 | 1.49× faster |
| float64 | scalar 3 | 134.3 | 90.1 | 1.49× faster |
| frombuffer | 3 elements | 247.6 | 166.0 | 1.49× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,455.0 | 5,663.5 | 1.49× faster |
| Output reuse: invert | 512 × 3, int64 | 648.5 | 433.5 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,606.5 | 1,072.0 | 1.50× faster |
| Output reuse: remainder | 8 × 3, float64 | 771.2 | 514.1 | 1.50× faster |
| frombuffer | 1,024 elements | 246.2 | 164.1 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,629.0 | 3,083.5 | 1.50× faster |
| Output reuse: isfinite | 512 × 3, float64 | 679.4 | 451.9 | 1.50× faster |
| Array method: reshape | 3 elements | 208.9 | 138.7 | 1.51× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,413.0 | 938.0 | 1.51× faster |
| Arguments: empty like shape | 8 × 3, float64 | 387.5 | 257.0 | 1.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,881.5 | 3,237.5 | 1.51× faster |
| in-place floor divide | 1,024 elements | 1,941.0 | 1,286.5 | 1.51× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,197.5 | 3,443.5 | 1.51× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,252.0 | 3,478.0 | 1.51× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,050.9 | 695.0 | 1.51× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,145.3 | 17,274.1 | 1.51× faster |
| Arguments: take clip | 8 × 3, float64 | 1,061.1 | 698.6 | 1.52× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,403.9 | 17,305.3 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,386.5 | 2,870.5 | 1.53× faster |
| integer operator.multiply | 1,024 elements, int64 | 846.7 | 553.7 | 1.53× faster |
| Output reuse: log | 8 × 3, float64 | 502.0 | 328.2 | 1.53× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,860.7 | 17,486.2 | 1.54× faster |
| integer operator.add | 1,024 elements, int64 | 693.7 | 451.0 | 1.54× faster |
| nvarray | 3 elements | 169.1 | 109.6 | 1.54× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,827.0 | 1,182.0 | 1.55× faster |
| integer true divide | 1,024 elements, int64 | 2,410.2 | 1,555.3 | 1.55× faster |
| integer add | 1,024 elements, int64 | 677.4 | 436.7 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,915.5 | 2,518.5 | 1.55× faster |
| zeros | 3 elements | 168.8 | 108.4 | 1.56× faster |
| concatenate | 3 elements | 580.0 | 371.7 | 1.56× faster |
| iterable | 1,024 elements | 132.6 | 84.7 | 1.57× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,064.6 | 679.3 | 1.57× faster |
| Arguments: transpose axes | 512 × 3, float64 | 468.1 | 298.6 | 1.57× faster |
| integer divide | 1,024 elements, int64 | 2,442.9 | 1,557.8 | 1.57× faster |
| bitwise xor | 1,024 elements | 680.3 | 433.2 | 1.57× faster |
| Arguments: transpose axes | 8 × 3, float64 | 467.4 | 297.0 | 1.57× faster |
| empty | 3 elements | 167.1 | 106.0 | 1.58× faster |
| Output reuse: exp | 8 × 3, float64 | 497.1 | 315.2 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,869.5 | 2,452.0 | 1.58× faster |
| iterable | 3 elements | 132.4 | 83.8 | 1.58× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,936.7 | 2,484.1 | 1.58× faster |
| Output reuse: subtract | 512 × 3, float64 | 915.6 | 576.9 | 1.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,023.5 | 3,163.5 | 1.59× faster |
| Output reuse: abs | 512 × 3, float64 | 764.8 | 481.6 | 1.59× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,462.9 | 1,547.3 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,131.0 | 2,587.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,074.0 | 3,167.0 | 1.60× faster |
| Output reuse: logical not | 8 × 3, float64 | 401.5 | 249.8 | 1.61× faster |
| Output reuse: multiply | 512 × 3, float64 | 930.9 | 578.8 | 1.61× faster |
| flip | 1,024 elements | 417.5 | 259.4 | 1.61× faster |
| isinf | 1,024 elements | 589.6 | 366.2 | 1.61× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,774.0 | 2,343.5 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 20,737.5 | 12,864.0 | 1.61× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.5 | 3,163.5 | 1.61× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 874.3 | 540.0 | 1.62× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,517.5 | 2,170.4 | 1.62× faster |
| flip | 3 elements | 420.3 | 259.2 | 1.62× faster |
| integer operator.subtract | 1,024 elements, int64 | 730.8 | 450.4 | 1.62× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,038.5 | 638.7 | 1.63× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 931.0 | 572.5 | 1.63× faster |
| nvarray | 1,024 elements | 291.6 | 179.2 | 1.63× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,903.0 | 2,393.0 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,638.5 | 12,641.0 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,456.5 | 13,128.0 | 1.63× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,255.0 | 767.0 | 1.64× faster |
| less | 1,024 elements | 533.8 | 325.5 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,781.5 | 12,672.0 | 1.64× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,561.5 | 3,390.2 | 1.64× faster |
| integer operator.invert | 1,024 elements, int64 | 560.7 | 341.3 | 1.64× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,222.6 | 742.3 | 1.65× faster |
| equal | 1,024 elements | 530.5 | 321.9 | 1.65× faster |
| logical or | 1,024 elements | 1,591.3 | 964.0 | 1.65× faster |
| where(condition): 1d | 8 elements | 370.3 | 223.4 | 1.66× faster |
| log | 1,024 elements | 6,079.6 | 3,666.3 | 1.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,531.0 | 11,775.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,084.0 | 5,469.5 | 1.66× faster |
| copysign | 3 elements | 396.4 | 238.6 | 1.66× faster |
| Output reuse: log | 512 × 3, float64 | 8,808.7 | 5,295.9 | 1.66× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,160.0 | 1,297.3 | 1.66× faster |
| greater | 1,024 elements | 534.4 | 320.5 | 1.67× faster |
| indices | 32 × 32 | 3,086.5 | 1,849.3 | 1.67× faster |
| greater equal | 1,024 elements | 537.1 | 321.7 | 1.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,776.5 | 3,449.0 | 1.67× faster |
| copysign | 1,024 elements | 1,246.7 | 743.5 | 1.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,363.5 | 11,535.5 | 1.68× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,640.5 | 9,904.0 | 1.68× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,075.5 | 638.8 | 1.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,824.5 | 11,168.0 | 1.69× faster |
| var | 1,024 elements | 10,381.8 | 6,156.1 | 1.69× faster |
| integer operator.negative | 1,024 elements, int64 | 580.1 | 343.8 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,053.0 | 11,291.0 | 1.69× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,526.5 | 904.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,411.0 | 5,573.0 | 1.69× faster |
| Output reuse: clip | 512 × 3, float64 | 2,426.5 | 1,436.7 | 1.69× faster |
| array | 3 elements | 318.7 | 188.4 | 1.69× faster |
| sinh | 3 elements | 405.5 | 239.7 | 1.69× faster |
| random.rand | 1,024 elements | 6,160.2 | 3,639.7 | 1.69× faster |
| in-place power | 1,024 elements | 797.5 | 471.0 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,219.0 | 10,129.0 | 1.70× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 973.5 | 572.5 | 1.70× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,518.5 | 2,068.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,579.0 | 928.0 | 1.70× faster |
| Output reuse: negative | 512 × 3, float64 | 750.8 | 440.9 | 1.70× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 419.5 | 246.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,914.5 | 3,461.0 | 1.71× faster |
| less equal | 1,024 elements | 548.9 | 320.8 | 1.71× faster |
| Arguments: take clip | 512 × 3, float64 | 2,521.6 | 1,473.6 | 1.71× faster |
| empty | 1,024 elements | 216.9 | 126.7 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,260.0 | 12,998.0 | 1.71× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,620.0 | 10,241.5 | 1.72× faster |
| diagonal | 1 × 3 | 614.6 | 356.9 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,243.5 | 12,904.5 | 1.72× faster |
| Output reuse: log1p | 8 × 3, float64 | 561.0 | 325.0 | 1.73× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,216.5 | 703.0 | 1.73× faster |
| Arguments: empty like shape | 512 × 3, float64 | 439.9 | 253.9 | 1.73× faster |
| not equal | 1,024 elements | 555.5 | 320.4 | 1.73× faster |
| size | 1,024 elements | 218.5 | 125.5 | 1.74× faster |
| Output reuse: exp | 512 × 3, float64 | 8,660.5 | 4,964.7 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,036.5 | 2,884.0 | 1.75× faster |
| diagonal | 32 × 32 | 617.5 | 353.2 | 1.75× faster |
| exp | 1,024 elements | 6,005.2 | 3,430.8 | 1.75× faster |
| size | 3 elements | 217.3 | 124.1 | 1.75× faster |
| empty like | 3 elements | 279.1 | 159.3 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,656.5 | 4,918.5 | 1.76× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,264.5 | 1,281.5 | 1.77× faster |
| Array method: min | 1,024 elements | 716.6 | 405.4 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,925.0 | 2,219.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,836.5 | 4,989.0 | 1.77× faster |
| Output reuse: log2 | 8 × 3, float64 | 534.8 | 301.6 | 1.77× faster |
| ndim | 1,024 elements | 196.3 | 110.5 | 1.78× faster |
| bincount | 3 elements | 350.9 | 196.9 | 1.78× faster |
| ndim | 3 elements | 194.8 | 109.3 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,023.0 | 1,693.0 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,633.5 | 9,872.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,301.0 | 1,843.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,691.0 | 3,173.0 | 1.79× faster |
| column stack | 1,024 elements | 2,594.6 | 1,446.3 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 943.7 | 525.8 | 1.79× faster |
| Array method: max | 1,024 elements | 724.1 | 402.8 | 1.80× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 404.5 | 225.0 | 1.80× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,743.5 | 2,081.5 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,665.5 | 3,145.0 | 1.80× faster |
| Array protocol: unpickle | 3 int64 elements | 2,932.1 | 1,626.7 | 1.80× faster |
| fmax | 3 elements | 427.1 | 236.4 | 1.81× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 378.4 | 209.4 | 1.81× faster |
| fmin | 3 elements | 427.3 | 236.4 | 1.81× faster |
| fabs | 3 elements | 360.5 | 199.2 | 1.81× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 438.1 | 242.0 | 1.81× faster |
| atleast 2d | 3 elements | 463.2 | 255.8 | 1.81× faster |
| integer subtract | 1,024 elements, int64 | 684.1 | 377.4 | 1.81× faster |
| Output reuse: radians | 8 × 3, float64 | 396.3 | 218.4 | 1.81× faster |
| fromiter | 3 elements | 531.6 | 292.8 | 1.82× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 17,344.0 | 9,545.0 | 1.82× faster |
| negative | 1,024 elements | 565.9 | 311.4 | 1.82× faster |
| atleast 2d | 1,024 elements | 465.1 | 255.7 | 1.82× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 933.0 | 512.5 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,668.5 | 916.5 | 1.82× faster |
| var | 3 elements | 8,918.2 | 4,897.1 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,471.5 | 808.0 | 1.82× faster |
| add | 3 elements | 371.7 | 204.0 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,588.0 | 2,518.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,111.5 | 2,804.5 | 1.82× faster |
| Arguments: bincount weights | 8 elements | 523.4 | 287.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,053.5 | 2,771.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,148.5 | 2,820.5 | 1.83× faster |
| bitwise invert | 1,024 elements | 566.5 | 309.9 | 1.83× faster |
| bitwise or | 1,024 elements | 677.5 | 370.0 | 1.83× faster |
| invert | 1,024 elements | 565.7 | 308.9 | 1.83× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 661.3 | 361.0 | 1.83× faster |
| Arguments: tobytes order | 512 × 3, float64 | 949.4 | 517.8 | 1.83× faster |
| Output reuse: expm1 | 8 × 3, float64 | 543.9 | 296.1 | 1.84× faster |
| bitwise not | 1,024 elements | 567.5 | 308.9 | 1.84× faster |
| multiply | 3 elements | 372.7 | 202.8 | 1.84× faster |
| subtract | 3 elements | 368.4 | 200.0 | 1.84× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,939.0 | 1,052.2 | 1.84× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 444.6 | 241.1 | 1.84× faster |
| arcsinh | 3 elements | 403.7 | 218.5 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,687.0 | 912.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,703.0 | 2,537.0 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,800.0 | 10,126.5 | 1.86× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,485.5 | 800.0 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,413.0 | 9,377.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,784.5 | 2,570.0 | 1.86× faster |
| Output reuse: divide | 8 × 3, float64 | 594.5 | 319.1 | 1.86× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,434.5 | 769.5 | 1.86× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,318.0 | 707.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,772.5 | 2,555.5 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,681.0 | 2,502.0 | 1.87× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,237.5 | 1,195.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,278.5 | 2,280.0 | 1.88× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,145.0 | 2,738.0 | 1.88× faster |
| searchsorted | 1,024 elements | 13,614.6 | 7,244.7 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,453.0 | 773.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,305.5 | 694.5 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,120.0 | 1,656.5 | 1.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,250.0 | 2,256.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 788.5 | 418.0 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,941.5 | 2,086.0 | 1.89× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 424.5 | 224.5 | 1.89× faster |
| Arguments: fromiter count | 8 Python integers | 704.6 | 372.6 | 1.89× faster |
| rad2deg | 3 elements | 328.3 | 173.5 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,540.5 | 2,397.5 | 1.89× faster |
| Output reuse: add | 8 × 3, float64 | 601.1 | 317.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,449.0 | 764.0 | 1.90× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,025.5 | 540.5 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,476.0 | 777.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,747.0 | 2,498.0 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,425.5 | 1,802.5 | 1.90× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,917.0 | 2,587.0 | 1.90× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,884.0 | 2,568.0 | 1.90× faster |
| Array method: all | 1,024 elements | 1,325.7 | 696.9 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,502.5 | 2,888.5 | 1.90× faster |
| operator.xor | 1,024 elements | 685.8 | 359.3 | 1.91× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,491.5 | 780.0 | 1.91× faster |
| squeeze | 1 × 16 × 64 | 286.5 | 149.7 | 1.91× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 455.0 | 237.5 | 1.92× faster |
| Array method: copy | 3 elements | 250.0 | 130.4 | 1.92× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,842.0 | 2,525.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,962.5 | 2,587.0 | 1.92× faster |
| Output reuse: greater equal | 512 × 3, float64 | 797.7 | 415.8 | 1.92× faster |
| integer greater | 1,024 elements, int64 | 648.9 | 338.0 | 1.92× faster |
| integer greater equal | 1,024 elements, int64 | 657.3 | 341.7 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,683.0 | 11,263.0 | 1.93× faster |
| logical xor | 3 elements | 370.8 | 192.6 | 1.93× faster |
| rint | 3 elements | 362.4 | 188.0 | 1.93× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,847.5 | 1,995.5 | 1.93× faster |
| arange | 1,024 elements | 664.1 | 344.2 | 1.93× faster |
| Output reuse: log10 | 8 × 3, float64 | 588.9 | 304.8 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,928.5 | 2,030.5 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,893.5 | 2,012.0 | 1.94× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,122.5 | 580.0 | 1.94× faster |
| Output reuse: subtract | 8 × 3, float64 | 602.7 | 311.2 | 1.94× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,080.0 | 2,622.5 | 1.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,536.0 | 792.5 | 1.94× faster |
| where(condition): 2d | 8 × 2 | 664.2 | 342.6 | 1.94× faster |
| integer less | 1,024 elements, int64 | 656.7 | 338.4 | 1.94× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,277.0 | 658.0 | 1.94× faster |
| Array method: flatten | 3 elements | 255.5 | 131.5 | 1.94× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,556.5 | 801.0 | 1.94× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 457.0 | 235.0 | 1.94× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,191.5 | 12,954.0 | 1.94× faster |
| arctan2 | 3 elements | 402.8 | 206.9 | 1.95× faster |
| abs | 1,024 elements | 591.1 | 303.6 | 1.95× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,131.0 | 2,634.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,155.0 | 2,644.5 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,235.0 | 4,734.5 | 1.95× faster |
| sin out | 8 elements | 424.7 | 217.7 | 1.95× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 456.5 | 234.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,140.0 | 2,633.5 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,997.0 | 2,558.5 | 1.95× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,339.0 | 685.5 | 1.95× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,357.1 | 694.2 | 1.95× faster |
| fmin.different | 3 elements | 389.1 | 199.0 | 1.96× faster |
| logical or | 3 elements | 373.3 | 190.9 | 1.96× faster |
| right shift | 1,024 elements | 747.0 | 382.0 | 1.96× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,539.5 | 787.0 | 1.96× faster |
| Output reuse: multiply | 8 × 3, float64 | 606.7 | 310.0 | 1.96× faster |
| integer less equal | 1,024 elements, int64 | 659.4 | 336.1 | 1.96× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,927.5 | 2,508.0 | 1.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,538.5 | 783.0 | 1.96× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,961.5 | 1,505.5 | 1.97× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,956.5 | 2,009.5 | 1.97× faster |
| integer divmod | 3 elements, int64 | 914.5 | 463.7 | 1.97× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,395.0 | 2,226.5 | 1.97× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,861.7 | 2,462.2 | 1.97× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,124.5 | 569.5 | 1.97× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,085.5 | 549.5 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,710.0 | 2,383.5 | 1.98× faster |
| empty like | 1,024 elements | 311.2 | 157.4 | 1.98× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 699.8 | 353.7 | 1.98× faster |
| absolute | 1,024 elements | 600.8 | 303.5 | 1.98× faster |
| degrees | 3 elements | 334.4 | 168.9 | 1.98× faster |
| log10 | 3 elements | 384.5 | 194.2 | 1.98× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,015.0 | 2,027.5 | 1.98× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 698.5 | 352.7 | 1.98× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 700.6 | 352.6 | 1.99× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,526.0 | 12,342.0 | 1.99× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,593.4 | 13,879.2 | 1.99× faster |
| deg2rad | 3 elements | 327.5 | 164.7 | 1.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,671.5 | 2,345.0 | 1.99× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,919.5 | 1,465.0 | 1.99× faster |
| expm1 | 3 elements | 379.5 | 190.4 | 1.99× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,117.5 | 2,567.0 | 1.99× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,985.0 | 1,996.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,811.0 | 3,411.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,157.5 | 2,081.5 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,248.0 | 1,124.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,784.5 | 3,392.0 | 2.00× faster |
| log1p | 3 elements | 384.1 | 191.8 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,620.5 | 3,804.0 | 2.00× faster |
| radians | 3 elements | 328.3 | 163.6 | 2.01× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,505.5 | 749.0 | 2.01× faster |
| log2 | 3 elements | 378.3 | 188.1 | 2.01× faster |
| log | 3 elements | 375.1 | 186.3 | 2.01× faster |
| arctan | 3 elements | 375.5 | 186.4 | 2.01× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,549.0 | 4,730.5 | 2.02× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,121.0 | 2,036.5 | 2.02× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,315.5 | 11,500.5 | 2.03× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,257.5 | 619.5 | 2.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,761.5 | 2,345.0 | 2.03× faster |
| arange | 3 elements | 354.5 | 174.5 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,503.5 | 1,724.5 | 2.03× faster |
| arcsin | 3 elements | 375.7 | 184.9 | 2.03× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,006.0 | 987.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.5 | 2,804.0 | 2.03× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,098.0 | 12,343.5 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,896.5 | 3,391.5 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,469.0 | 4,164.0 | 2.03× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,479.5 | 3,675.0 | 2.04× faster |
| cumprod | 1,024 elements | 5,190.6 | 2,549.5 | 2.04× faster |
| integer operator.greater | 1,024 elements, int64 | 676.9 | 332.3 | 2.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,640.0 | 2,768.5 | 2.04× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,491.5 | 731.5 | 2.04× faster |
| take | 1,024 elements | 2,219.3 | 1,087.7 | 2.04× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,190.0 | 583.0 | 2.04× faster |
| interp.periodic | 1,024 elements | 37,959.4 | 18,577.9 | 2.04× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.9 | 195.2 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,875.0 | 10,704.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,294.5 | 1,611.5 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,238.5 | 1,583.0 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,209.0 | 4,010.0 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,847.5 | 11,157.5 | 2.05× faster |
| 3D vector component-wise multiplication | pre-existing rows | 401.4 | 196.0 | 2.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,207.0 | 2,054.0 | 2.05× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,580.5 | 2,724.5 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,666.5 | 1,790.0 | 2.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,072.5 | 12,698.0 | 2.05× faster |
| integer operator.less | 1,024 elements, int64 | 682.9 | 332.4 | 2.05× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,089.5 | 530.0 | 2.06× faster |
| prod | 1,024 elements | 2,355.1 | 1,143.9 | 2.06× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,316.7 | 1,125.1 | 2.06× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,098.5 | 533.0 | 2.06× faster |
| integer operator.greater equal | 1,024 elements, int64 | 685.6 | 332.6 | 2.06× faster |
| 2D vector subtraction | pre-existing rows | 396.0 | 192.1 | 2.06× faster |
| integer equal | 1,024 elements, int64 | 574.6 | 278.7 | 2.06× faster |
| exp | 3 elements | 374.7 | 181.7 | 2.06× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,361.5 | 660.2 | 2.06× faster |
| 3D vector subtraction | pre-existing rows | 398.2 | 193.0 | 2.06× faster |
| integer operator.less equal | 1,024 elements, int64 | 687.8 | 332.9 | 2.07× faster |
| 2D vector addition | pre-existing rows | 399.5 | 193.3 | 2.07× faster |
| divide | 3 elements | 356.8 | 172.5 | 2.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,020.0 | 1,458.5 | 2.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,510.0 | 1,695.0 | 2.07× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,534.0 | 740.5 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,558.5 | 8,943.0 | 2.08× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,530.0 | 737.0 | 2.08× faster |
| true divide | 3 elements | 357.1 | 172.0 | 2.08× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,008.9 | 5,782.8 | 2.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,371.0 | 660.0 | 2.08× faster |
| isfinite | 3 elements | 381.1 | 183.3 | 2.08× faster |
| operator.divmod | 3 elements | 972.4 | 467.7 | 2.08× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 734.0 | 353.0 | 2.08× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,105.0 | 2,455.0 | 2.08× faster |
| 3D vector addition | pre-existing rows | 404.2 | 194.1 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,272.5 | 1,568.5 | 2.09× faster |
| integer add | 3 elements, int64 | 363.7 | 174.3 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,080.0 | 1,475.0 | 2.09× faster |
| random.uniform | 1,024 elements | 7,824.5 | 3,743.8 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,444.5 | 2,126.0 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,230.0 | 10,615.5 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,531.0 | 8,848.5 | 2.09× faster |
| Arguments: interp period | 512 elements | 16,826.1 | 8,028.8 | 2.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,163.5 | 2,463.5 | 2.10× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,534.4 | 5,978.0 | 2.10× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,391.0 | 663.0 | 2.10× faster |
| integer multiply | 3 elements, int64 | 364.7 | 173.7 | 2.10× faster |
| signbit | 3 elements | 365.3 | 173.7 | 2.10× faster |
| Output reuse: not equal | 512 × 3, float64 | 794.2 | 376.8 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,942.5 | 921.0 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,565.0 | 1,690.0 | 2.11× faster |
| Output reuse: less equal | 512 × 3, float64 | 793.2 | 376.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,423.0 | 674.5 | 2.11× faster |
| Output reuse: less | 512 × 3, float64 | 793.1 | 375.6 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,726.5 | 8,391.0 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,773.0 | 8,400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,298.0 | 1,558.0 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.5 | 523.0 | 2.12× faster |
| copy | 3 elements | 429.2 | 202.6 | 2.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,551.0 | 5,919.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,280.0 | 603.5 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.0 | 570.5 | 2.12× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,311.5 | 2,030.0 | 2.12× faster |
| isnan | 3 elements | 379.0 | 178.1 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 747.5 | 351.0 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 730.5 | 343.0 | 2.13× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,275.0 | 10,928.5 | 2.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,148.0 | 539.0 | 2.13× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,171.5 | 11,337.5 | 2.13× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,923.0 | 1,839.0 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,797.0 | 842.0 | 2.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,927.5 | 903.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,454.0 | 2,551.5 | 2.14× faster |
| Output reuse: equal | 512 × 3, float64 | 795.5 | 372.1 | 2.14× faster |
| Output reuse: concatenate | 8 × 3, float64 | 809.2 | 377.8 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,660.5 | 1,706.5 | 2.15× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,499.5 | 10,955.0 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,058.0 | 8,404.5 | 2.15× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,557.0 | 3,046.0 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,251.5 | 581.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,207.0 | 1,952.5 | 2.15× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,521.0 | 2,096.0 | 2.16× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,213.0 | 562.0 | 2.16× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,201.0 | 555.5 | 2.16× faster |
| isinf | 3 elements | 380.1 | 175.8 | 2.16× faster |
| integer mod | 3 elements, int64 | 391.3 | 180.8 | 2.16× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 814.3 | 375.4 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,210.5 | 558.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,262.5 | 1,503.5 | 2.17× faster |
| Array method: astype | 3 elements | 317.8 | 146.4 | 2.17× faster |
| where(condition): 1d | 512 elements | 1,448.4 | 666.7 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,170.0 | 538.5 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,345.5 | 8,441.0 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,413.5 | 1,569.5 | 2.17× faster |
| Array method: flatten | 1,024 elements | 437.3 | 201.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,274.5 | 1,505.0 | 2.18× faster |
| integer floor divide | 3 elements, int64 | 384.4 | 176.5 | 2.18× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,198.5 | 550.0 | 2.18× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,042.9 | 478.5 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,610.0 | 2,572.5 | 2.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,064.0 | 3,237.5 | 2.18× faster |
| Output reuse: sign | 8 × 3, float64 | 402.2 | 184.3 | 2.18× faster |
| integer not equal | 1,024 elements, int64 | 606.1 | 277.6 | 2.18× faster |
| hypot | 3 elements | 374.9 | 171.7 | 2.18× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,192.5 | 546.0 | 2.18× faster |
| integer remainder | 3 elements, int64 | 391.6 | 179.1 | 2.19× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,329.5 | 1,521.5 | 2.19× faster |
| Output reuse: rint | 8 × 3, float64 | 371.5 | 169.2 | 2.20× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,711.0 | 2,145.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,216.5 | 553.5 | 2.20× faster |
| arcsinh | 1,024 elements | 16,993.9 | 7,725.6 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,435.0 | 652.0 | 2.20× faster |
| left shift | 1,024 elements | 692.3 | 314.5 | 2.20× faster |
| Output reuse: floor | 8 × 3, float64 | 382.9 | 173.9 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,270.5 | 577.0 | 2.20× faster |
| argmax | 1,024 elements | 1,134.7 | 515.3 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,324.5 | 7,863.0 | 2.20× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,596.0 | 2,085.5 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,342.5 | 1,516.5 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,931.0 | 1,329.5 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,167.5 | 3,246.5 | 2.21× faster |
| integer subtract | 3 elements, int64 | 379.0 | 171.6 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,707.5 | 2,131.0 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,370.0 | 1,525.5 | 2.21× faster |
| integer operator.equal | 1,024 elements, int64 | 607.9 | 275.1 | 2.21× faster |
| Array method: copy | 1,024 elements | 437.0 | 197.7 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,409.5 | 1,540.0 | 2.21× faster |
| floor | 3 elements | 338.1 | 152.4 | 2.22× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,379.5 | 2,870.5 | 2.22× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,388.0 | 1,523.0 | 2.22× faster |
| ceil | 3 elements | 338.2 | 151.9 | 2.23× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,082.5 | 1,384.0 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,270.0 | 22,565.5 | 2.23× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,144.0 | 513.5 | 2.23× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,116.6 | 1,395.3 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,401.5 | 1,520.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,010.0 | 22,780.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,864.5 | 2,169.5 | 2.24× faster |
| bitwise and | 3 elements | 363.8 | 162.2 | 2.24× faster |
| Output reuse: ceil | 8 × 3, float64 | 386.1 | 172.1 | 2.24× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,256.4 | 1,451.3 | 2.24× faster |
| integer power | 3 elements, int64 | 363.4 | 161.9 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 884.5 | 394.0 | 2.24× faster |
| integer pow | 3 elements, int64 | 363.5 | 161.9 | 2.25× faster |
| operator.right shift | 1,024 elements | 805.0 | 357.4 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,806.0 | 1,689.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,938.5 | 2,187.5 | 2.26× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 667.5 | 295.5 | 2.26× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,549.5 | 2,453.5 | 2.26× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,615.0 | 2,038.5 | 2.26× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,306.5 | 577.0 | 2.26× faster |
| bitwise xor | 3 elements | 367.7 | 162.3 | 2.27× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,887.0 | 2,153.5 | 2.27× faster |
| Output reuse: sqrt | 8 × 3, float64 | 375.0 | 165.1 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,829.5 | 1,245.5 | 2.27× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,256.5 | 552.5 | 2.27× faster |
| tan | 3 elements | 340.8 | 149.8 | 2.28× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,117.5 | 1,809.5 | 2.28× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,307.0 | 1,892.5 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 663.5 | 291.5 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,330.5 | 584.0 | 2.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,797.0 | 1,665.5 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,417.5 | 621.5 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,417.5 | 1,498.0 | 2.28× faster |
| left shift | 3 elements | 372.8 | 163.4 | 2.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,679.0 | 2,487.0 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,072.5 | 7,911.5 | 2.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,845.0 | 807.0 | 2.29× faster |
| cos | 3 elements | 342.0 | 149.3 | 2.29× faster |
| right shift | 3 elements | 379.2 | 165.4 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,266.0 | 551.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,856.5 | 2,113.5 | 2.30× faster |
| sin | 3 elements | 341.3 | 148.3 | 2.30× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,670.4 | 2,463.2 | 2.30× faster |
| Output reuse: invert | 8 × 3, int64 | 375.1 | 162.9 | 2.30× faster |
| sqrt out | 8 elements | 367.4 | 159.5 | 2.30× faster |
| divmod | 3 elements | 895.2 | 388.5 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,363.5 | 11,002.0 | 2.31× faster |
| Output reuse: hypot | 8 × 3, float64 | 770.4 | 333.3 | 2.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,899.0 | 1,254.0 | 2.31× faster |
| maximum | 3 elements | 380.7 | 164.6 | 2.31× faster |
| integer operator.not equal | 1,024 elements, int64 | 631.9 | 273.2 | 2.31× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,258.0 | 543.8 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 870.0 | 376.0 | 2.31× faster |
| repeat | 1,024 elements | 2,824.1 | 1,219.3 | 2.32× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,339.0 | 1,438.5 | 2.32× faster |
| bitwise or | 3 elements | 376.9 | 162.2 | 2.32× faster |
| Array protocol: pickle | 3 int64 elements | 4,311.2 | 1,855.2 | 2.32× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,537.3 | 11,412.3 | 2.33× faster |
| logical and | 3 elements | 373.3 | 160.4 | 2.33× faster |
| squared distance | 1,024 elements | 1,543.4 | 662.8 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,583.0 | 1,967.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,119.0 | 480.0 | 2.33× faster |
| minimum | 3 elements | 380.4 | 163.1 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,316.0 | 564.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,294.0 | 554.5 | 2.33× faster |
| Output reuse: signbit | 8 × 3, float64 | 378.3 | 162.1 | 2.33× faster |
| transpose | 16 × 64 | 360.6 | 154.5 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,320.0 | 565.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 877.0 | 374.5 | 2.34× faster |
| Output reuse: negative | 8 × 3, float64 | 388.3 | 165.8 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 670.0 | 286.0 | 2.34× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,312.5 | 559.5 | 2.35× faster |
| Output reuse: abs | 8 × 3, float64 | 386.2 | 164.5 | 2.35× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,344.0 | 571.0 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,823.5 | 2,047.0 | 2.36× faster |
| arccos | 3 elements | 336.6 | 142.8 | 2.36× faster |
| Output reuse: vecdot | 8 × 3, float64 | 882.9 | 373.9 | 2.36× faster |
| Output reuse: positive | 8 × 3, float64 | 385.3 | 162.9 | 2.37× faster |
| integer power | 1,024 elements, int64 | 2,375.6 | 1,002.7 | 2.37× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,653.0 | 1,963.5 | 2.37× faster |
| copy | 1,024 elements | 647.2 | 273.1 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,848.0 | 10,900.5 | 2.37× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,305.0 | 550.0 | 2.37× faster |
| shape | 1,024 elements | 202.7 | 85.4 | 2.37× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,110.4 | 467.5 | 2.38× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,684.5 | 708.5 | 2.38× faster |
| nonzero | 3 elements | 506.5 | 213.0 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,107.5 | 3,408.0 | 2.38× faster |
| vstack | 1,024 elements | 2,276.3 | 956.8 | 2.38× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,958.5 | 1,243.5 | 2.38× faster |
| in-place right shift | 1,024 elements | 1,292.5 | 543.0 | 2.38× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,194.9 | 2,180.3 | 2.38× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,247.2 | 942.6 | 2.38× faster |
| integer pow | 1,024 elements, int64 | 2,376.3 | 996.7 | 2.38× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,829.0 | 1,186.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 887.5 | 372.0 | 2.39× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,292.5 | 541.5 | 2.39× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,334.5 | 558.5 | 2.39× faster |
| 3D vector component-wise division | pre-existing rows | 385.8 | 161.4 | 2.39× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,661.5 | 1,531.0 | 2.39× faster |
| integer operator.add | 3 elements, int64 | 393.1 | 164.3 | 2.39× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,043.0 | 1,689.5 | 2.39× faster |
| shape | 3 elements | 202.7 | 84.7 | 2.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,853.5 | 773.5 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,837.0 | 1,183.0 | 2.40× faster |
| Output reuse: isnan | 8 × 3, float64 | 392.1 | 163.4 | 2.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,833.0 | 7,419.0 | 2.40× faster |
| integer not equal | 3 elements, int64 | 365.0 | 151.8 | 2.40× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,309.5 | 544.5 | 2.40× faster |
| random.randint | 1,024 elements | 11,406.4 | 4,738.0 | 2.41× faster |
| Output reuse: isfinite | 8 × 3, float64 | 390.4 | 162.1 | 2.41× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,145.4 | 1,721.0 | 2.41× faster |
| integer operator.multiply | 3 elements, int64 | 394.2 | 163.6 | 2.41× faster |
| unravel index | 3 elements | 767.8 | 318.5 | 2.41× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 730.5 | 303.0 | 2.41× faster |
| integer greater equal | 3 elements, int64 | 363.9 | 150.9 | 2.41× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,509.5 | 1,869.5 | 2.41× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,123.0 | 465.5 | 2.41× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 916.8 | 379.9 | 2.41× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,312.5 | 543.5 | 2.41× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,296.5 | 536.0 | 2.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,509.5 | 622.5 | 2.42× faster |
| integer operator.power | 1,024 elements, int64 | 2,396.7 | 987.3 | 2.43× faster |
| 2D vector component-wise division | pre-existing rows | 385.5 | 158.8 | 2.43× faster |
| operator.floordiv | 3 elements | 414.8 | 170.8 | 2.43× faster |
| integer negative | 3 elements, int64 | 335.0 | 137.9 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,165.0 | 479.5 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 895.0 | 368.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,875.0 | 2,004.0 | 2.43× faster |
| integer greater | 3 elements, int64 | 366.4 | 150.5 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,445.0 | 10,450.0 | 2.43× faster |
| transpose | 1 × 3 | 360.7 | 148.1 | 2.44× faster |
| integer operator.subtract | 3 elements, int64 | 398.6 | 163.6 | 2.44× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,054.0 | 10,282.0 | 2.44× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,190.0 | 488.0 | 2.44× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 587.6 | 240.9 | 2.44× faster |
| bitwise not | 3 elements | 330.3 | 135.2 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,297.0 | 9,536.0 | 2.44× faster |
| integer equal | 3 elements, int64 | 365.5 | 149.6 | 2.44× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,861.0 | 760.5 | 2.45× faster |
| integer operator.remainder | 3 elements, int64 | 415.6 | 169.8 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 762.5 | 311.5 | 2.45× faster |
| Output reuse: isinf | 8 × 3, float64 | 392.5 | 160.3 | 2.45× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,485.5 | 1,423.0 | 2.45× faster |
| bitwise invert | 3 elements | 330.2 | 134.6 | 2.45× faster |
| integer less equal | 3 elements, int64 | 369.7 | 150.7 | 2.45× faster |
| invert | 3 elements | 330.3 | 134.6 | 2.45× faster |
| logical not | 3 elements | 339.8 | 138.4 | 2.46× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,502.5 | 1,018.2 | 2.46× faster |
| integer less | 3 elements, int64 | 369.7 | 150.4 | 2.46× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,088.0 | 6,951.5 | 2.46× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,845.7 | 5,221.7 | 2.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,992.0 | 2,027.5 | 2.46× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 568.5 | 2.46× faster |
| isscalar | 3 elements | 680.3 | 276.1 | 2.46× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,074.5 | 6,926.0 | 2.47× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,022.5 | 2,035.5 | 2.47× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,340.0 | 542.5 | 2.47× faster |
| Output reuse: round | 8 × 3, float64 | 926.5 | 374.6 | 2.47× faster |
| integer positive | 3 elements, int64 | 329.2 | 133.1 | 2.47× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,372.5 | 554.0 | 2.48× faster |
| not equal | 3 elements | 376.9 | 151.9 | 2.48× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,004.0 | 2,015.5 | 2.48× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,823.5 | 1,137.0 | 2.48× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,310.0 | 527.5 | 2.48× faster |
| isscalar | 1,024 elements | 681.0 | 274.0 | 2.49× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,871.0 | 6,783.5 | 2.49× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,836.8 | 738.4 | 2.49× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,971.5 | 1,193.5 | 2.49× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,113.5 | 1,652.0 | 2.49× faster |
| Output reuse: fabs | 8 × 3, float64 | 402.5 | 161.6 | 2.49× faster |
| arcsin | 1,024 elements | 6,186.4 | 2,483.0 | 2.49× faster |
| greater equal | 3 elements | 378.0 | 151.7 | 2.49× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,957.0 | 6,800.5 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,266.0 | 507.5 | 2.49× faster |
| Arguments: tobytes order | 8 × 3, float64 | 376.5 | 150.8 | 2.50× faster |
| equal | 3 elements | 379.1 | 151.8 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,997.0 | 2,000.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,111.5 | 5,246.0 | 2.50× faster |
| sign | 3 elements | 341.4 | 136.5 | 2.50× faster |
| interp.unordered | 3 elements | 771.0 | 308.2 | 2.50× faster |
| integer operator.power | 3 elements, int64 | 386.3 | 154.4 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,314.0 | 525.0 | 2.50× faster |
| less equal | 3 elements | 377.5 | 150.8 | 2.50× faster |
| greater | 3 elements | 380.1 | 151.8 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 908.5 | 362.5 | 2.51× faster |
| arctan | 1,024 elements | 6,169.5 | 2,461.5 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 871.0 | 347.5 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 909.5 | 362.0 | 2.51× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,931.5 | 1,165.5 | 2.52× faster |
| less | 3 elements | 379.7 | 150.8 | 2.52× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,330.0 | 528.0 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,234.5 | 10,388.5 | 2.53× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,430.0 | 566.0 | 2.53× faster |
| positive | 3 elements | 335.6 | 132.8 | 2.53× faster |
| unique: return counts | 512 elements | 12,750.5 | 5,044.0 | 2.53× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,338.5 | 529.5 | 2.53× faster |
| operator.left shift | 1,024 elements | 699.2 | 275.9 | 2.53× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,215.0 | 1,661.5 | 2.54× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,499.5 | 591.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,230.5 | 3,236.5 | 2.54× faster |
| reshape | 1,024 elements | 631.5 | 248.3 | 2.54× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,534.5 | 603.0 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,107.0 | 1,613.5 | 2.55× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 759.0 | 298.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,306.5 | 2,082.5 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 762.0 | 299.0 | 2.55× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,296.5 | 1,293.5 | 2.55× faster |
| interp | 3 elements | 771.3 | 302.6 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,306.0 | 9,535.5 | 2.55× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,321.0 | 518.0 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,055.0 | 413.5 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 758.0 | 297.0 | 2.55× faster |
| integer absolute | 3 elements, int64 | 330.8 | 129.6 | 2.55× faster |
| log1p | 1,024 elements | 8,363.0 | 3,276.1 | 2.55× faster |
| operator.xor | 3 elements | 400.1 | 156.7 | 2.55× faster |
| integer minimum | 3 elements, int64 | 374.6 | 146.7 | 2.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,944.5 | 761.5 | 2.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,277.0 | 500.0 | 2.55× faster |
| integer operator.bitwise and | 3 elements, int64 | 395.5 | 154.7 | 2.56× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,423.5 | 556.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,915.5 | 1,138.5 | 2.56× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,953.1 | 762.6 | 2.56× faster |
| integer abs | 3 elements, int64 | 332.5 | 129.6 | 2.57× faster |
| integer operator.bitwise or | 3 elements, int64 | 397.8 | 154.9 | 2.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,969.0 | 3,491.2 | 2.57× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,108.0 | 820.5 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,176.5 | 1,235.5 | 2.57× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,318.0 | 2,067.5 | 2.57× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,462.5 | 2,122.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,380.0 | 536.0 | 2.57× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,322.0 | 513.0 | 2.58× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,348.0 | 1,687.0 | 2.58× faster |
| integer maximum | 3 elements, int64 | 376.0 | 145.8 | 2.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,241.0 | 1,253.0 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,006.0 | 1,548.0 | 2.59× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,422.0 | 549.0 | 2.59× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,123.0 | 1,205.5 | 2.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,442.0 | 556.0 | 2.59× faster |
| where | 1,024 elements | 1,768.9 | 681.9 | 2.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,396.0 | 1,694.5 | 2.59× faster |
| operator.left shift | 3 elements | 402.8 | 155.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,947.5 | 1,517.0 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,419.0 | 545.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 345.5 | 2.60× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,261.6 | 868.2 | 2.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,340.5 | 514.5 | 2.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,353.0 | 519.0 | 2.61× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 403.4 | 154.4 | 2.61× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,227.8 | 3,530.4 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,161.0 | 1,209.0 | 2.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,447.5 | 553.5 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,014.5 | 1,533.5 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,526.5 | 3,254.5 | 2.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,452.0 | 554.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,534.5 | 2,111.5 | 2.62× faster |
| Output reuse: sign | 512 × 3, float64 | 1,618.4 | 617.3 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,599.5 | 8,998.5 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.5 | 533.5 | 2.63× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,412.0 | 1,678.0 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 865.5 | 329.0 | 2.63× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,211.0 | 460.0 | 2.63× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,434.0 | 544.0 | 2.64× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,236.0 | 8,047.5 | 2.64× faster |
| log2 | 1,024 elements | 7,416.0 | 2,809.3 | 2.64× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,660.0 | 7,064.0 | 2.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,303.0 | 9,572.5 | 2.64× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,514.5 | 1,707.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,239.5 | 1,981.0 | 2.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 869.0 | 328.5 | 2.65× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,908.0 | 1,851.5 | 2.65× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,363.0 | 1,265.5 | 2.66× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,362.0 | 512.5 | 2.66× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,351.0 | 508.0 | 2.66× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,192.0 | 448.0 | 2.66× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,772.0 | 7,045.5 | 2.66× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,527.0 | 2,074.0 | 2.66× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,836.3 | 4,061.0 | 2.67× faster |
| diff | 1,024 elements | 2,154.7 | 807.4 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.5 | 543.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,545.5 | 2,074.5 | 2.67× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,516.0 | 1,687.5 | 2.68× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,072.5 | 400.5 | 2.68× faster |
| expm1 | 1,024 elements | 7,449.1 | 2,777.4 | 2.68× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,414.5 | 2,017.5 | 2.68× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,512.0 | 2,052.5 | 2.69× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,113.5 | 414.5 | 2.69× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,491.5 | 555.0 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,245.5 | 9,020.5 | 2.69× faster |
| frombuffer.offset | 1,024 elements | 480.3 | 178.6 | 2.69× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,372.0 | 510.0 | 2.69× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 743.0 | 276.0 | 2.69× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,094.5 | 406.0 | 2.70× faster |
| operator.right shift | 3 elements | 422.0 | 156.5 | 2.70× faster |
| frombuffer.offset | 3 elements | 481.5 | 178.5 | 2.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 885.0 | 328.0 | 2.70× faster |
| array equiv | 1,024 elements | 1,797.5 | 666.0 | 2.70× faster |
| dot | 1,024 elements | 634.9 | 235.0 | 2.70× faster |
| matmul | 1,024 elements | 889.3 | 329.1 | 2.70× faster |
| where(condition): 2d | 512 × 2 | 5,467.9 | 2,022.6 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,191.0 | 1,548.5 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,386.5 | 512.0 | 2.71× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,210.5 | 1,185.0 | 2.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,419.5 | 523.5 | 2.71× faster |
| arccos | 1,024 elements | 6,358.0 | 2,344.1 | 2.71× faster |
| count nonzero | 3 elements | 272.4 | 100.4 | 2.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 409.0 | 2.71× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.5 | 408.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,379.0 | 508.0 | 2.71× faster |
| around.decimals | 3 elements | 2,280.7 | 840.1 | 2.71× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,362.0 | 2,342.5 | 2.72× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,520.0 | 559.5 | 2.72× faster |
| integer operator.equal | 3 elements, int64 | 394.8 | 145.2 | 2.72× faster |
| sqrt | 3 elements | 326.7 | 120.0 | 2.72× faster |
| integer operator.not equal | 3 elements, int64 | 394.5 | 144.9 | 2.72× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,536.5 | 2,033.5 | 2.72× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,498.0 | 550.0 | 2.72× faster |
| in-place mod | 3 elements | 891.0 | 327.0 | 2.72× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,349.0 | 7,093.5 | 2.73× faster |
| integer operator.greater equal | 3 elements, int64 | 394.7 | 144.6 | 2.73× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,359.0 | 497.5 | 2.73× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19,037.5 | 6,964.0 | 2.73× faster |
| integer operator.negative | 3 elements, int64 | 353.7 | 129.3 | 2.74× faster |
| integer operator.greater | 3 elements, int64 | 394.9 | 144.3 | 2.74× faster |
| integer operator.invert | 3 elements, int64 | 349.6 | 127.6 | 2.74× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,430.5 | 522.0 | 2.74× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.0 | 401.0 | 2.74× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,312.5 | 1,208.5 | 2.74× faster |
| integer operator.less | 3 elements, int64 | 398.1 | 145.2 | 2.74× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,367.5 | 498.5 | 2.74× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,122.0 | 408.5 | 2.75× faster |
| column stack | 3 elements | 1,630.5 | 593.6 | 2.75× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,517.3 | 552.2 | 2.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,331.0 | 1,212.0 | 2.75× faster |
| integer operator.less equal | 3 elements, int64 | 397.8 | 144.7 | 2.75× faster |
| round.decimals | 3 elements | 2,322.2 | 843.2 | 2.75× faster |
| absolute | 3 elements | 342.4 | 124.2 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,063.0 | 1,473.5 | 2.76× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,144.5 | 415.0 | 2.76× faster |
| negative | 3 elements | 343.2 | 124.4 | 2.76× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,335.5 | 484.0 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,115.5 | 1,491.5 | 2.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,617.5 | 2,035.5 | 2.76× faster |
| abs | 3 elements | 343.2 | 124.2 | 2.76× faster |
| nonzero | 1,024 elements | 2,886.1 | 1,043.9 | 2.76× faster |
| 3D vector absolute value | pre-existing rows | 343.4 | 124.2 | 2.76× faster |
| 2D vector absolute value | pre-existing rows | 342.5 | 123.8 | 2.77× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,535.6 | 554.5 | 2.77× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,393.5 | 2,306.5 | 2.77× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,460.5 | 526.5 | 2.77× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,198.9 | 432.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,467.5 | 2,329.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,349.5 | 2,284.5 | 2.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,101.0 | 396.0 | 2.78× faster |
| in-place floor divide | 3 elements | 917.0 | 329.5 | 2.78× faster |
| integer operator.positive | 3 elements, int64 | 348.8 | 125.1 | 2.79× faster |
| vstack | 3 elements | 1,814.5 | 649.6 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,361.0 | 487.0 | 2.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,573.0 | 1,992.0 | 2.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,023.0 | 723.0 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,576.0 | 1,992.5 | 2.80× faster |
| array equal | 1,024 elements | 1,575.7 | 562.9 | 2.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,461.0 | 521.5 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,463.5 | 521.5 | 2.81× faster |
| in-place bitwise xor | 1,024 elements | 1,217.5 | 433.0 | 2.81× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,529.4 | 3,389.1 | 2.81× faster |
| integer true divide | 3 elements, int64 | 815.8 | 289.2 | 2.82× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,214.0 | 6,808.5 | 2.82× faster |
| sort | 3 elements, non-monotonic | 796.9 | 282.2 | 2.82× faster |
| reshape | 3 elements | 654.0 | 231.5 | 2.83× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,558.4 | 549.9 | 2.83× faster |
| integer divide | 3 elements, int64 | 817.1 | 288.3 | 2.83× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,443.7 | 509.0 | 2.84× faster |
| diag | 3 elements | 1,013.3 | 356.6 | 2.84× faster |
| 2D vector unary plus | pre-existing rows | 355.0 | 124.9 | 2.84× faster |
| 3D vector unary plus | pre-existing rows | 355.3 | 124.9 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,230.0 | 432.0 | 2.85× faster |
| eye | 2 × 2 | 995.0 | 349.4 | 2.85× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,446.8 | 859.0 | 2.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,658.5 | 1,984.0 | 2.85× faster |
| diag | 32 elements | 1,345.4 | 471.6 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,398.5 | 489.5 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,485.0 | 519.5 | 2.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,132.0 | 396.0 | 2.86× faster |
| fliplr | 3 elements | 345.5 | 120.7 | 2.86× faster |
| integer positive | 1,024 elements, int64 | 571.9 | 199.4 | 2.87× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,143.5 | 4,581.0 | 2.87× faster |
| broadcast arrays | 3 elements | 1,043.6 | 363.4 | 2.87× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,497.1 | 521.0 | 2.87× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,533.0 | 1,229.5 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,404.0 | 1,532.5 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,403.5 | 1,532.0 | 2.87× faster |
| distance | 1,024 elements | 2,354.1 | 818.4 | 2.88× faster |
| vecdot | 1,024 elements | 806.6 | 280.4 | 2.88× faster |
| ones | 1,024 elements | 1,120.8 | 389.5 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,145.5 | 1,092.0 | 2.88× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,726.5 | 5,458.5 | 2.88× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,425.0 | 1,535.5 | 2.88× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,976.0 | 1,379.0 | 2.88× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 770.0 | 267.0 | 2.88× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,017.5 | 5,201.0 | 2.89× faster |
| integer operator.absolute | 3 elements, int64 | 350.7 | 121.4 | 2.89× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,412.0 | 1,526.5 | 2.89× faster |
| fliplr | 1,024 elements | 347.9 | 120.2 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,430.0 | 1,530.5 | 2.89× faster |
| broadcast arrays | 1,024 elements | 1,044.9 | 360.3 | 2.90× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,295.5 | 446.5 | 2.90× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,432.5 | 1,527.5 | 2.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,455.5 | 501.5 | 2.90× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,273.6 | 783.3 | 2.90× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,270.0 | 436.5 | 2.91× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.5 | 381.5 | 2.91× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,137.0 | 390.0 | 2.92× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,435.0 | 492.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,409.5 | 2,197.5 | 2.92× faster |
| inner | 1,024 elements | 840.8 | 287.8 | 2.92× faster |
| Output reuse: clip | 8 × 3, float64 | 1,807.3 | 618.6 | 2.92× faster |
| random.rand | 3 elements | 530.4 | 181.5 | 2.92× faster |
| Arguments: index range | 512 × 3, float64 | 26,984.2 | 9,223.4 | 2.93× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 773.5 | 264.0 | 2.93× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,027.0 | 5,123.0 | 2.93× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,539.5 | 5,297.0 | 2.93× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,499.5 | 511.0 | 2.93× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,447.0 | 492.5 | 2.94× faster |
| in-place bitwise or | 1,024 elements | 1,195.0 | 406.0 | 2.94× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,149.0 | 390.0 | 2.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,611.0 | 1,565.0 | 2.95× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,155.5 | 392.0 | 2.95× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,259.0 | 427.0 | 2.95× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,146.0 | 388.0 | 2.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,118.0 | 1,054.5 | 2.96× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.5 | 380.0 | 2.96× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 617.4 | 208.3 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,608.0 | 2,227.0 | 2.97× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 748.0 | 252.0 | 2.97× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,532.5 | 3,209.7 | 2.97× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.0 | 376.0 | 2.97× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,404.5 | 472.5 | 2.97× faster |
| argmin | 1,024 elements | 1,110.6 | 373.2 | 2.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,726.5 | 1,588.0 | 2.98× faster |
| integer operator.positive | 1,024 elements, int64 | 595.0 | 199.9 | 2.98× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,538.5 | 1,524.5 | 2.98× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,931.6 | 5,004.5 | 2.98× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,172.5 | 726.2 | 2.99× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,122.0 | 375.0 | 2.99× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,290.5 | 4,440.2 | 2.99× faster |
| flatnonzero | 3 elements | 894.2 | 298.6 | 2.99× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,223.5 | 407.5 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,771.0 | 1,588.5 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,742.5 | 2,576.5 | 3.01× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,311.5 | 1,434.0 | 3.01× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,206.8 | 733.7 | 3.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,498.0 | 498.0 | 3.01× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 618.8 | 205.6 | 3.01× faster |
| flatnonzero | 1,024 elements | 3,377.4 | 1,121.6 | 3.01× faster |
| isneginf | 1,024 elements | 1,725.1 | 572.4 | 3.01× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,449.1 | 480.6 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,516.0 | 502.5 | 3.02× faster |
| Output reuse: fmax | 8 × 3, float64 | 621.1 | 205.8 | 3.02× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,289.5 | 427.0 | 3.02× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,334.5 | 1,435.0 | 3.02× faster |
| in-place power | 3 elements | 421.5 | 139.5 | 3.02× faster |
| operator.matmul | 1,024 elements | 896.3 | 296.6 | 3.02× faster |
| integer operator.true divide | 3 elements, int64 | 841.2 | 277.9 | 3.03× faster |
| bool | scalar 1,024 | 255.6 | 84.4 | 3.03× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,787.0 | 2,571.0 | 3.03× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,598.0 | 1,518.0 | 3.03× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 781.5 | 258.0 | 3.03× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,714.5 | 1,225.5 | 3.03× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,080.5 | 6,953.5 | 3.03× faster |
| Output reuse: minimum | 8 × 3, float64 | 622.1 | 205.0 | 3.03× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,238.5 | 408.0 | 3.04× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,083.3 | 356.3 | 3.04× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.5 | 1,513.0 | 3.04× faster |
| Output reuse: radians | 512 × 3, float64 | 2,419.7 | 795.5 | 3.04× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,243.5 | 408.5 | 3.04× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,433.0 | 470.5 | 3.05× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,398.5 | 459.0 | 3.05× faster |
| Output reuse: fmin | 8 × 3, float64 | 619.5 | 202.9 | 3.05× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,740.5 | 1,224.5 | 3.05× faster |
| Arguments: unique equal nan | 512 elements | 11,150.6 | 3,645.0 | 3.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,777.5 | 1,234.0 | 3.06× faster |
| Output reuse: maximum | 8 × 3, float64 | 618.4 | 202.0 | 3.06× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,243.0 | 406.0 | 3.06× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,621.3 | 4,447.0 | 3.06× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,629.0 | 1,184.0 | 3.07× faster |
| linspace: endpoint=False | 512 samples | 4,772.4 | 1,556.8 | 3.07× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,251.0 | 408.0 | 3.07× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,406.5 | 458.5 | 3.07× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,485.0 | 484.0 | 3.07× faster |
| bool | scalar 3 | 255.8 | 83.3 | 3.07× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,297.0 | 421.5 | 3.08× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,325.0 | 430.5 | 3.08× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,543.0 | 6,999.0 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,287.0 | 417.5 | 3.08× faster |
| Array protocol: contains | 1,024 int64 elements | 1,691.3 | 548.4 | 3.08× faster |
| round | 1,024 elements | 1,274.1 | 413.0 | 3.08× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,315.5 | 426.0 | 3.09× faster |
| squared length | 1,024 elements | 707.8 | 229.0 | 3.09× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,341.5 | 434.0 | 3.09× faster |
| result type | 1,024 elements | 223.5 | 72.3 | 3.09× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,377.5 | 444.5 | 3.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,607.0 | 6,967.5 | 3.10× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,794.5 | 1,223.5 | 3.10× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,635.0 | 1,494.0 | 3.10× faster |
| sin out | 512 elements | 4,075.2 | 1,313.5 | 3.10× faster |
| around | 1,024 elements | 1,399.3 | 450.7 | 3.10× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,554.5 | 822.5 | 3.11× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,302.0 | 419.0 | 3.11× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,452.0 | 1,432.5 | 3.11× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 616.0 | 198.2 | 3.11× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,365.7 | 439.3 | 3.11× faster |
| ptp | 1,024 elements | 2,441.8 | 784.8 | 3.11× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,816.5 | 1,225.0 | 3.12× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,998.6 | 641.4 | 3.12× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,412.0 | 6,856.5 | 3.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,899.2 | 608.0 | 3.12× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,662.0 | 1,170.5 | 3.13× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,037.5 | 1,289.5 | 3.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,400.5 | 447.0 | 3.13× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,876.5 | 1,554.0 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,851.5 | 1,226.0 | 3.14× faster |
| 3D vector negation | pre-existing rows | 364.8 | 116.1 | 3.14× faster |
| radians | 1,024 elements | 1,733.1 | 550.7 | 3.15× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,197.5 | 1,651.5 | 3.15× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,752.5 | 1,508.0 | 3.15× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,341.5 | 425.5 | 3.15× faster |
| result type | 3 elements | 226.5 | 71.8 | 3.15× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,527.0 | 484.0 | 3.15× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,899.5 | 1,235.5 | 3.16× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,283.0 | 7,054.5 | 3.16× faster |
| deg2rad | 1,024 elements | 1,732.5 | 548.1 | 3.16× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,514.0 | 1,427.5 | 3.16× faster |
| Output reuse: copysign | 8 × 3, float64 | 595.8 | 188.1 | 3.17× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 373.1 | 117.6 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,803.5 | 1,513.0 | 3.17× faster |
| ones like | 1,024 elements | 1,352.2 | 425.3 | 3.18× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,007.0 | 945.4 | 3.18× faster |
| stack | 1,024 elements | 2,789.4 | 876.4 | 3.18× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 756.0 | 237.0 | 3.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,608.5 | 1,443.5 | 3.19× faster |
| linspace: dtype=bool | 512 samples | 6,448.2 | 2,019.5 | 3.19× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,344.0 | 420.5 | 3.20× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 686.5 | 214.7 | 3.20× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,466.5 | 7,007.5 | 3.21× faster |
| array equiv | 3 elements | 1,528.7 | 476.7 | 3.21× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,399.5 | 435.5 | 3.21× faster |
| Output reuse: less equal | 8 × 3, float64 | 600.0 | 186.6 | 3.22× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,948.2 | 605.6 | 3.22× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,255.0 | 1,631.5 | 3.22× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,255.0 | 389.5 | 3.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,479.0 | 459.0 | 3.22× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,618.5 | 5,777.5 | 3.22× faster |
| Output reuse: sin | 512 × 3, float64 | 10,364.9 | 3,212.5 | 3.23× faster |
| linspace: dtype=int64 | 512 samples | 7,322.8 | 2,268.9 | 3.23× faster |
| full | 1,024 elements | 978.2 | 302.8 | 3.23× faster |
| Output reuse: not equal | 8 × 3, float64 | 606.1 | 187.6 | 3.23× faster |
| eye | 32 × 32 | 1,459.4 | 451.7 | 3.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,588.0 | 1,110.0 | 3.23× faster |
| trace | 32 × 32 | 1,007.1 | 311.5 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,116.0 | 1,273.0 | 3.23× faster |
| Arguments: searchsorted right | 512 elements | 993.9 | 307.0 | 3.24× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,850.2 | 571.2 | 3.24× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,142.5 | 968.6 | 3.24× faster |
| Array method: prod | 3 elements | 678.8 | 209.2 | 3.24× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,092.5 | 1,260.5 | 3.25× faster |
| full like | 1,024 elements | 1,129.0 | 347.6 | 3.25× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,359.5 | 418.1 | 3.25× faster |
| moveaxis | 1 × 3 | 2,050.8 | 629.5 | 3.26× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,351.0 | 414.0 | 3.26× faster |
| linspace: dtype=float64 | 512 samples | 5,675.4 | 1,739.1 | 3.26× faster |
| Output reuse: equal | 8 × 3, float64 | 605.0 | 184.4 | 3.28× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,410.5 | 429.5 | 3.28× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,325.5 | 403.0 | 3.29× faster |
| cumsum | 1,024 elements | 3,857.0 | 1,170.5 | 3.30× faster |
| array equal | 3 elements | 1,259.2 | 381.7 | 3.30× faster |
| Output reuse: greater equal | 8 × 3, float64 | 601.8 | 182.3 | 3.30× faster |
| nanmin | 1,024 elements, finite/NaN | 2,957.0 | 895.1 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,164.5 | 1,259.5 | 3.31× faster |
| Output reuse: less | 8 × 3, float64 | 608.2 | 183.9 | 3.31× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,154.8 | 2,163.2 | 3.31× faster |
| take | 3 elements | 819.8 | 247.3 | 3.32× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,900.0 | 874.0 | 3.32× faster |
| Output reuse: argmin | 8 × 3, float64 | 879.4 | 265.0 | 3.32× faster |
| moveaxis | 16 × 64 | 2,094.5 | 629.8 | 3.33× faster |
| all | 1,024 elements | 2,108.4 | 633.8 | 3.33× faster |
| Output reuse: greater | 8 × 3, float64 | 606.2 | 182.1 | 3.33× faster |
| log10 | 1,024 elements | 9,346.2 | 2,807.0 | 3.33× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,536.4 | 7,963.7 | 3.33× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,586.5 | 3,474.8 | 3.33× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,287.0 | 385.5 | 3.34× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,302.5 | 389.5 | 3.34× faster |
| nanmax | 1,024 elements, finite/NaN | 2,933.7 | 876.9 | 3.35× faster |
| diff | 3 elements | 1,722.1 | 514.5 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,150.0 | 1,239.5 | 3.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,807.5 | 1,136.5 | 3.35× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,543.0 | 460.5 | 3.35× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,361.0 | 406.0 | 3.35× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,630.7 | 4,058.1 | 3.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,212.0 | 1,252.5 | 3.36× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,921.0 | 1,163.0 | 3.37× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,870.4 | 554.4 | 3.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,511.5 | 448.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,713.0 | 3,468.5 | 3.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,472.5 | 436.0 | 3.38× faster |
| Array method: max | 3 elements | 543.9 | 161.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,134.5 | 1,223.5 | 3.38× faster |
| isposinf | 1,024 elements | 2,161.7 | 639.5 | 3.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,549.0 | 1,342.0 | 3.39× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,199.5 | 1,238.5 | 3.39× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,453.0 | 428.5 | 3.39× faster |
| Output reuse: argmax | 8 × 3, float64 | 894.4 | 263.7 | 3.39× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,402.0 | 413.0 | 3.39× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,981.5 | 877.7 | 3.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,627.5 | 1,360.5 | 3.40× faster |
| Array method: sum | 1,024 elements | 774.3 | 226.7 | 3.42× faster |
| 2D vector negation | pre-existing rows | 397.2 | 115.9 | 3.43× faster |
| Array method: min | 3 elements | 547.9 | 159.7 | 3.43× faster |
| Output reuse: positive | 512 × 3, float64 | 1,004.9 | 292.4 | 3.44× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,287.0 | 374.0 | 3.44× faster |
| in-place bitwise and | 1,024 elements | 1,148.0 | 333.5 | 3.44× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,362.4 | 395.5 | 3.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,468.0 | 426.0 | 3.45× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,359.2 | 394.3 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,519.0 | 3,340.0 | 3.45× faster |
| rollaxis | 1 × 3 | 612.6 | 177.5 | 3.45× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,186.0 | 1,212.0 | 3.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,423.0 | 412.0 | 3.45× faster |
| rollaxis | 16 × 64 | 612.7 | 177.2 | 3.46× faster |
| in-place left shift | 1,024 elements | 1,212.0 | 350.5 | 3.46× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,927.0 | 1,134.5 | 3.46× faster |
| trace | 1 × 3 | 1,007.0 | 290.0 | 3.47× faster |
| Arguments: index range | 8 × 3, float64 | 2,280.8 | 656.5 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,609.0 | 3,341.5 | 3.47× faster |
| sin | 1,024 elements | 6,801.8 | 1,956.2 | 3.48× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,229.0 | 5,519.0 | 3.48× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,664.0 | 5,638.0 | 3.49× faster |
| rad2deg | 1,024 elements | 1,727.4 | 493.2 | 3.50× faster |
| degrees | 1,024 elements | 1,751.4 | 497.2 | 3.52× faster |
| Arguments: fromiter count | 512 Python integers | 10,365.7 | 2,940.9 | 3.52× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,974.0 | 5,657.0 | 3.53× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,087.0 | 1,156.5 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,373.5 | 3,212.0 | 3.54× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,531.0 | 432.0 | 3.54× faster |
| operator.divmod | 1,024 elements | 10,062.7 | 2,838.8 | 3.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,652.0 | 1,311.5 | 3.55× faster |
| Array method: any | 3 elements | 1,167.9 | 328.7 | 3.55× faster |
| ravel multi index | 3 elements | 941.5 | 262.8 | 3.58× faster |
| Output reuse: cos | 512 × 3, float64 | 10,735.9 | 2,995.3 | 3.58× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,975.3 | 550.9 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,715.0 | 3,542.5 | 3.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,538.5 | 1,263.5 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,912.0 | 3,594.5 | 3.59× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,658.3 | 1,016.4 | 3.60× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,345.9 | 929.1 | 3.60× faster |
| integer divmod | 1,024 elements, int64 | 10,099.7 | 2,803.3 | 3.60× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,081.0 | 3,075.5 | 3.60× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,405.5 | 390.0 | 3.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,805.0 | 3,547.5 | 3.61× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,583.3 | 715.4 | 3.61× faster |
| cos | 1,024 elements | 7,573.6 | 2,096.7 | 3.61× faster |
| ix  | 1,024 elements | 1,917.3 | 530.3 | 3.62× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,015.0 | 6,088.0 | 3.62× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,751.0 | 6,001.0 | 3.62× faster |
| meshgrid | two 32-element vectors | 10,891.1 | 2,999.2 | 3.63× faster |
| cross | 1,024 × 3 | 23,332.7 | 6,409.9 | 3.64× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,769.7 | 1,035.4 | 3.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,671.5 | 3,474.5 | 3.65× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,809.0 | 7,624.0 | 3.65× faster |
| ix  | 3 elements | 1,874.5 | 513.5 | 3.65× faster |
| intp | scalar 1,024 | 300.1 | 82.0 | 3.66× faster |
| Array protocol: iter | 1,024 int64 elements | 28,820.0 | 7,863.5 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,233.5 | 3,063.5 | 3.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,632.0 | 985.3 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,457.5 | 3,108.0 | 3.69× faster |
| fromiter | 1,024 elements | 19,937.1 | 5,395.7 | 3.69× faster |
| linspace: retstep=True | 512 samples | 5,401.8 | 1,458.0 | 3.70× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,374.4 | 910.6 | 3.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,674.5 | 1,530.5 | 3.71× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,422.8 | 653.2 | 3.71× faster |
| expand dims | 1,024 elements | 1,247.6 | 336.2 | 3.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,508.0 | 1,753.0 | 3.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,262.5 | 340.0 | 3.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,842.0 | 1,303.5 | 3.71× faster |
| hstack | 1,024 elements | 2,031.5 | 546.8 | 3.72× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,829.5 | 1,298.5 | 3.72× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,597.0 | 1,772.5 | 3.72× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,595.5 | 1,234.5 | 3.72× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,717.0 | 1,534.5 | 3.73× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,112.0 | 1,370.0 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,119.0 | 2,977.5 | 3.73× faster |
| Output reuse: stack | 8 × 3, float64 | 2,436.2 | 652.0 | 3.74× faster |
| stack | 3 elements | 1,955.1 | 522.9 | 3.74× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,632.5 | 1,238.0 | 3.74× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,261.0 | 603.6 | 3.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,622.5 | 1,234.0 | 3.75× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,186.4 | 316.5 | 3.75× faster |
| identity | 2 × 2 | 1,385.9 | 369.3 | 3.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,724.0 | 1,525.0 | 3.75× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,189.5 | 316.8 | 3.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,636.5 | 1,234.5 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,965.5 | 2,916.0 | 3.76× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,259.0 | 600.5 | 3.76× faster |
| Output reuse: tan | 512 × 3, float64 | 11,137.0 | 2,957.4 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,753.0 | 1,523.5 | 3.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,648.0 | 1,230.5 | 3.78× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,696.5 | 1,243.0 | 3.78× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,679.7 | 443.5 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,833.5 | 1,276.0 | 3.79× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,679.0 | 442.2 | 3.80× faster |
| expand dims | 3 elements | 1,279.7 | 337.0 | 3.80× faster |
| intp | scalar 3 | 314.7 | 82.7 | 3.81× faster |
| argwhere | 1,024 elements | 5,281.4 | 1,380.4 | 3.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,545.0 | 664.5 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,754.5 | 1,502.0 | 3.83× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,739.6 | 973.0 | 3.84× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,334.5 | 1,386.5 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,626.0 | 3,532.5 | 3.86× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,189.5 | 307.5 | 3.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,790.0 | 3,562.0 | 3.87× faster |
| int64 | scalar 3 | 317.1 | 81.8 | 3.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,713.0 | 1,215.5 | 3.88× faster |
| outer | 1,024 elements | 12,115.4 | 3,122.3 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,223.0 | 3,143.5 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,213.5 | 1,080.0 | 3.90× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 840.1 | 215.1 | 3.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,609.5 | 1,435.5 | 3.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,320.0 | 1,616.5 | 3.91× faster |
| int64 | scalar 1,024 | 317.9 | 81.2 | 3.92× faster |
| tan | 1,024 elements | 8,099.0 | 2,068.6 | 3.92× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,474.0 | 376.0 | 3.92× faster |
| full like | 3 elements | 840.3 | 214.3 | 3.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,605.0 | 1,427.5 | 3.93× faster |
| clip | 1,024 elements | 2,324.7 | 592.0 | 3.93× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,189.3 | 557.2 | 3.93× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,693.0 | 3,483.0 | 3.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,094.0 | 1,040.5 | 3.93× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,277.5 | 1,087.0 | 3.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,480.0 | 3,168.5 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,531.5 | 1,658.0 | 3.94× faster |
| identity | 32 × 32 | 1,865.5 | 473.4 | 3.94× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,937.0 | 1,506.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,075.5 | 2,806.5 | 3.95× faster |
| Arguments: searchsorted right | 8 elements | 958.6 | 242.9 | 3.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,304.0 | 3,114.0 | 3.95× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,171.6 | 296.2 | 3.96× faster |
| amin | 1,024 elements | 1,405.3 | 355.1 | 3.96× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 860.3 | 217.3 | 3.96× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,743.5 | 1,449.5 | 3.96× faster |
| Output reuse: std | 512 × 3, float64 | 28,896.9 | 7,291.4 | 3.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,890.5 | 3,502.5 | 3.97× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 852.6 | 214.2 | 3.98× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,091.0 | 1,024.0 | 4.00× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 855.2 | 213.6 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,326.5 | 581.0 | 4.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,293.0 | 3,067.5 | 4.01× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,194.3 | 298.0 | 4.01× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,606.0 | 650.0 | 4.01× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,470.5 | 616.0 | 4.01× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,600.6 | 2,393.0 | 4.01× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,353.5 | 585.0 | 4.02× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,877.5 | 1,460.0 | 4.03× faster |
| Output reuse: right shift | 8 × 3, int64 | 724.7 | 179.4 | 4.04× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,524.0 | 623.5 | 4.05× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 882.3 | 217.2 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,938.5 | 2,692.5 | 4.06× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,736.8 | 2,394.9 | 4.07× faster |
| Output reuse: var | 512 × 3, float64 | 28,105.0 | 6,911.0 | 4.07× faster |
| broadcast to | 1,024 elements | 2,005.2 | 492.6 | 4.07× faster |
| amax | 1,024 elements | 1,425.8 | 349.9 | 4.07× faster |
| 3D vector addition | indexed row, tuple as left operand | 896.9 | 220.1 | 4.07× faster |
| broadcast shapes | 1,024 elements | 1,119.9 | 274.6 | 4.08× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 888.0 | 217.6 | 4.08× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 857.0 | 209.4 | 4.09× faster |
| 2D vector addition | indexed row, tuple as right operand | 878.7 | 214.5 | 4.10× faster |
| full | 3 elements | 696.0 | 169.8 | 4.10× faster |
| Output reuse: left shift | 8 × 3, int64 | 715.9 | 174.6 | 4.10× faster |
| 2D vector addition | indexed row, tuple as left operand | 894.9 | 218.2 | 4.10× faster |
| positive | 1,024 elements | 804.6 | 195.9 | 4.11× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,588.0 | 629.5 | 4.11× faster |
| broadcast shapes | 3 elements | 1,132.2 | 275.3 | 4.11× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 903.1 | 218.7 | 4.13× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,321.0 | 562.0 | 4.13× faster |
| Array protocol: iter | 3 int64 elements | 586.1 | 141.9 | 4.13× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,606.9 | 2,082.9 | 4.13× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 909.0 | 219.5 | 4.14× faster |
| broadcast to | 3 elements | 2,013.0 | 485.5 | 4.15× faster |
| linalg.det | 32 × 32 | 9,593.2 | 2,300.9 | 4.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,911.0 | 2,611.0 | 4.18× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,508.9 | 7,049.0 | 4.19× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,569.5 | 613.5 | 4.19× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,701.5 | 1,600.0 | 4.19× faster |
| determinant | 32 × 32 | 9,631.1 | 2,297.8 | 4.19× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,088.3 | 497.3 | 4.20× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 904.9 | 215.4 | 4.20× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,870.8 | 445.0 | 4.20× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,311.5 | 548.5 | 4.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,231.5 | 3,137.5 | 4.22× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,537.1 | 7,003.1 | 4.22× faster |
| bincount | 1,024 elements | 1,314.8 | 311.7 | 4.22× faster |
| Arguments: std correction | 512 × 3, float64 | 29,519.1 | 6,987.0 | 4.22× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 891.6 | 211.0 | 4.23× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,316.5 | 547.5 | 4.23× faster |
| Arguments: var correction | 512 × 3, float64 | 28,522.7 | 6,736.1 | 4.23× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,199.5 | 3,116.5 | 4.24× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,440.0 | 576.0 | 4.24× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,331.5 | 1,258.5 | 4.24× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,667.1 | 6,762.1 | 4.24× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,916.8 | 687.5 | 4.24× faster |
| repeat | 3 elements | 846.0 | 199.4 | 4.24× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,510.0 | 591.5 | 4.24× faster |
| 3D vector addition | indexed row, tuple as right operand | 916.5 | 215.9 | 4.25× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 916.4 | 215.7 | 4.25× faster |
| Output reuse: sum | 512 × 3, float64 | 8,873.9 | 2,087.1 | 4.25× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,725.4 | 405.1 | 4.26× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,581.0 | 604.5 | 4.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,152.0 | 3,079.5 | 4.27× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,424.0 | 567.5 | 4.27× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,698.4 | 6,711.3 | 4.28× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,384.0 | 557.5 | 4.28× faster |
| fabs | 1,024 elements | 1,763.6 | 412.4 | 4.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,279.0 | 3,100.5 | 4.28× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,472.0 | 577.0 | 4.28× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,566.5 | 599.0 | 4.28× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,228.5 | 518.5 | 4.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,572.5 | 598.5 | 4.30× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,529.5 | 588.0 | 4.30× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,546.5 | 591.0 | 4.31× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,586.0 | 599.5 | 4.31× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,538.0 | 587.5 | 4.32× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,266.5 | 1,219.0 | 4.32× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,632.5 | 609.0 | 4.32× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,601.5 | 601.0 | 4.33× faster |
| Array method: any | 1,024 elements | 1,431.3 | 330.6 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,361.0 | 545.0 | 4.33× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,627.8 | 3,144.3 | 4.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,473.0 | 570.0 | 4.34× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,608.5 | 1,751.8 | 4.34× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,268.0 | 522.0 | 4.34× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,467.3 | 1,948.5 | 4.35× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,016.5 | 5,744.5 | 4.35× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,459.5 | 560.5 | 4.39× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,626.0 | 597.0 | 4.40× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,201.5 | 500.0 | 4.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,516.5 | 571.5 | 4.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 539.0 | 4.41× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,503.0 | 567.5 | 4.41× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,414.0 | 547.0 | 4.41× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,576.5 | 583.5 | 4.42× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,543.5 | 576.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,523.5 | 570.5 | 4.42× faster |
| ravel multi index | 1,024 elements | 5,630.5 | 1,268.7 | 4.44× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,813.0 | 633.2 | 4.44× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,454.0 | 551.5 | 4.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,054.5 | 1,360.0 | 4.45× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,876.7 | 420.7 | 4.46× faster |
| interp | 1,024 elements | 7,253.4 | 1,625.1 | 4.46× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,319.5 | 518.0 | 4.48× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,525.5 | 564.0 | 4.48× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,852.0 | 6,422.5 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.5 | 334.0 | 4.49× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,796.5 | 6,409.0 | 4.49× faster |
| vecdot | 3 elements | 695.9 | 154.4 | 4.51× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,326.5 | 515.5 | 4.51× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,856.7 | 632.1 | 4.52× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,349.0 | 516.5 | 4.55× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 577.0 | 4.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,832.5 | 1,060.5 | 4.56× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,443.0 | 316.5 | 4.56× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,575.0 | 564.5 | 4.56× faster |
| unique: return index | 512 elements | 14,827.6 | 3,248.2 | 4.56× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,345.5 | 513.5 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,440.0 | 534.0 | 4.57× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,488.9 | 762.5 | 4.58× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 810.0 | 177.0 | 4.58× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,639.5 | 575.5 | 4.59× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,501.5 | 545.0 | 4.59× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,503.5 | 543.0 | 4.61× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,030.0 | 5,859.5 | 4.61× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,441.0 | 529.0 | 4.61× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,275.5 | 493.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,446.5 | 530.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,530.5 | 547.0 | 4.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,503.0 | 1,403.5 | 4.63× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,375.0 | 512.0 | 4.64× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,421.5 | 522.0 | 4.64× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,573.5 | 554.0 | 4.65× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,096.6 | 2,600.9 | 4.65× faster |
| 2D vector subtraction | existing row, tuple as left operand | 668.5 | 143.7 | 4.65× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,638.5 | 567.0 | 4.65× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,922.5 | 1,057.5 | 4.65× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,387.0 | 512.5 | 4.66× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 671.4 | 144.1 | 4.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,595.5 | 557.0 | 4.66× faster |
| 2D vector addition | existing row, tuple as left operand | 673.5 | 144.5 | 4.66× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 667.9 | 143.2 | 4.66× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,462.9 | 742.2 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,480.0 | 531.5 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,466.0 | 1,170.5 | 4.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,024.0 | 646.5 | 4.68× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 932.4 | 198.9 | 4.69× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 994.5 | 212.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,397.0 | 1,150.0 | 4.69× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,440.5 | 1,371.0 | 4.70× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,508.0 | 5,852.0 | 4.70× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,733.5 | 1,219.5 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,808.5 | 597.0 | 4.70× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 668.1 | 141.9 | 4.71× faster |
| 2D vector addition | existing row, tuple as right operand | 668.8 | 141.7 | 4.72× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,657.5 | 563.0 | 4.72× faster |
| where | 3 elements | 822.2 | 174.1 | 4.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.5 | 1,016.5 | 4.72× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,624.0 | 555.0 | 4.73× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,395.1 | 718.0 | 4.73× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,279.5 | 482.0 | 4.73× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,216.5 | 5,539.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,582.5 | 545.5 | 4.73× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,023.0 | 5,492.5 | 4.74× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,713.0 | 1,205.5 | 4.74× faster |
| matmul | 3 elements | 768.9 | 162.2 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,785.0 | 587.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,769.0 | 1,214.0 | 4.75× faster |
| 2D vector subtraction | existing row, tuple as right operand | 665.2 | 139.9 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,041.0 | 638.5 | 4.76× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,277.5 | 478.0 | 4.76× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,542.5 | 533.5 | 4.77× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,586.0 | 542.5 | 4.77× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,562.5 | 537.0 | 4.77× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,596.5 | 544.0 | 4.77× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.5 | 523.0 | 4.78× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,475.0 | 517.0 | 4.79× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,334.0 | 278.5 | 4.79× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,671.2 | 557.6 | 4.79× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,245.0 | 467.5 | 4.80× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,542.0 | 529.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,671.0 | 1,180.0 | 4.81× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,427.5 | 505.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,423.0 | 1,127.5 | 4.81× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,607.5 | 541.0 | 4.82× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 704.0 | 145.8 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,299.0 | 476.0 | 4.83× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,090.5 | 225.5 | 4.84× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,220.5 | 459.0 | 4.84× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,601.0 | 537.5 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,555.5 | 1,147.5 | 4.84× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,495.5 | 514.5 | 4.85× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,021.5 | 829.1 | 4.85× faster |
| 3D vector addition | existing row, tuple as left operand | 708.9 | 146.1 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,414.5 | 497.5 | 4.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,503.0 | 1,131.5 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,750.5 | 1,180.5 | 4.87× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,516.0 | 516.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,586.5 | 530.0 | 4.88× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,639.5 | 540.5 | 4.88× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,962.5 | 811.0 | 4.89× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,728.0 | 1,172.0 | 4.89× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 709.0 | 145.0 | 4.89× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,297.0 | 469.0 | 4.90× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,711.6 | 553.3 | 4.90× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,397.8 | 1,099.7 | 4.91× faster |
| 3D vector subtraction | existing row, tuple as left operand | 715.9 | 145.6 | 4.92× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,797.0 | 568.6 | 4.92× faster |
| array split | 1,024 elements | 5,753.7 | 1,169.4 | 4.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,455.5 | 499.0 | 4.92× faster |
| array split | 3 elements | 4,902.6 | 995.7 | 4.92× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,440.1 | 1,103.5 | 4.93× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,531.5 | 513.5 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,794.0 | 1,174.0 | 4.94× faster |
| 3D vector addition | existing row, tuple as right operand | 704.5 | 142.7 | 4.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,200.5 | 1,052.5 | 4.94× faster |
| outer | 3 elements | 1,783.7 | 360.9 | 4.94× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,516.5 | 509.0 | 4.94× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 677.1 | 136.9 | 4.95× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,532.0 | 511.5 | 4.95× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,452.5 | 495.0 | 4.95× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,444.0 | 492.0 | 4.97× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,844.0 | 975.0 | 4.97× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,537.0 | 510.5 | 4.97× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 944.5 | 190.0 | 4.97× faster |
| interp.unordered | 1,024 elements | 61,453.1 | 12,351.8 | 4.98× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,523.5 | 1,109.5 | 4.98× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,308.2 | 3,674.9 | 4.98× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,562.5 | 1,113.5 | 5.00× faster |
| meshgrid | two 3-element vectors | 10,156.2 | 2,030.6 | 5.00× faster |
| 3D vector subtraction | existing row, tuple as right operand | 710.5 | 142.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,393.5 | 478.0 | 5.01× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,408.0 | 281.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,416.0 | 482.0 | 5.01× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,322.3 | 1,859.8 | 5.01× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 963.0 | 192.0 | 5.02× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,531.0 | 504.5 | 5.02× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,542.5 | 1,102.0 | 5.03× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,630.0 | 522.5 | 5.03× faster |
| split | 1,024 elements | 6,369.3 | 1,260.8 | 5.05× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,891.0 | 1,165.5 | 5.05× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,408.5 | 1,069.5 | 5.06× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,553.0 | 702.0 | 5.06× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 957.0 | 189.0 | 5.06× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,067.3 | 802.8 | 5.07× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 726.6 | 143.3 | 5.07× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,408.0 | 277.5 | 5.07× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,447.5 | 482.0 | 5.08× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,411.0 | 474.5 | 5.08× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,251.0 | 246.0 | 5.09× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,553.0 | 502.0 | 5.09× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,747.5 | 539.5 | 5.09× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,311.0 | 5,147.2 | 5.11× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,546.5 | 498.0 | 5.11× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,123.0 | 219.5 | 5.12× faster |
| split | 3 elements | 5,459.7 | 1,066.4 | 5.12× faster |
| searchsorted | 3 elements | 869.6 | 169.7 | 5.12× faster |
| Output reuse: stack | 512 × 3, float64 | 7,309.1 | 1,425.8 | 5.13× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,531.0 | 493.0 | 5.13× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,238.0 | 241.0 | 5.14× faster |
| integer operator.matmul | 3 elements, int64 | 739.9 | 143.2 | 5.17× faster |
| Array method: sum | 3 elements | 535.3 | 103.5 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,532.0 | 489.0 | 5.18× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,594.5 | 500.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,920.5 | 948.0 | 5.19× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,577.0 | 495.5 | 5.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,949.0 | 1,142.5 | 5.21× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,316.0 | 4,668.5 | 5.21× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,655.0 | 509.5 | 5.21× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,799.5 | 537.0 | 5.21× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,977.5 | 1,146.0 | 5.22× faster |
| Array protocol: repr | 1,024 int64 elements | 30,719.4 | 5,881.7 | 5.22× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,592.5 | 496.0 | 5.23× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 721.6 | 138.0 | 5.23× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,547.5 | 486.5 | 5.24× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,537.5 | 484.0 | 5.24× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,613.5 | 498.0 | 5.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,706.5 | 515.5 | 5.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,763.5 | 526.0 | 5.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,280.0 | 242.5 | 5.28× faster |
| zeros like: dtype=float | 8 elements | 1,059.0 | 200.5 | 5.28× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,276.0 | 241.5 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,734.5 | 517.0 | 5.29× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,278.0 | 241.5 | 5.29× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,953.0 | 1,121.5 | 5.31× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,274.5 | 240.0 | 5.31× faster |
| Array method: mean | 1,024 elements | 2,280.8 | 429.2 | 5.31× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,255.5 | 236.0 | 5.32× faster |
| arctan2 | 1,024 elements | 16,739.5 | 3,141.3 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,301.0 | 243.5 | 5.34× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,316.6 | 246.0 | 5.35× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,662.5 | 496.3 | 5.36× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,580.0 | 479.0 | 5.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,447.5 | 7,663.0 | 5.41× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,497.0 | 461.5 | 5.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,060.0 | 1,119.5 | 5.41× faster |
| around | 3 elements | 956.2 | 176.4 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,676.0 | 493.5 | 5.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,669.5 | 491.0 | 5.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,502.0 | 460.0 | 5.44× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,673.5 | 1,042.2 | 5.44× faster |
| Output reuse: mean | 512 × 3, float64 | 11,310.7 | 2,077.5 | 5.44× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,580.4 | 1,575.5 | 5.45× faster |
| sinh | 1,024 elements | 13,890.3 | 2,544.8 | 5.46× faster |
| zeros like: dtype=int | 8 elements | 1,078.3 | 197.1 | 5.47× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,673.5 | 488.5 | 5.47× faster |
| zeros like: dtype=bool | 8 elements | 1,114.3 | 203.3 | 5.48× faster |
| in-place bitwise or | 3 elements | 883.5 | 161.0 | 5.49× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,516.0 | 457.5 | 5.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,356.5 | 246.5 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,714.5 | 493.0 | 5.51× faster |
| zeros like: dtype=bool | 512 elements | 1,156.5 | 209.5 | 5.52× faster |
| linspace | 1,024 elements | 5,587.2 | 1,011.3 | 5.52× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,531.5 | 458.0 | 5.53× faster |
| in-place left shift | 3 elements | 903.5 | 163.0 | 5.54× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,582.0 | 465.0 | 5.55× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,386.0 | 429.5 | 5.56× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,361.5 | 421.5 | 5.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,288.5 | 408.0 | 5.61× faster |
| argsort | 3 elements, non-monotonic | 1,138.4 | 202.9 | 5.61× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,374.5 | 422.5 | 5.62× faster |
| array | 1,024 elements | 32,941.1 | 5,861.1 | 5.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,789.5 | 849.5 | 5.64× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,914.8 | 868.3 | 5.66× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,579.0 | 455.5 | 5.66× faster |
| zeros like: dtype=float | 512 elements | 1,299.5 | 229.3 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,448.5 | 431.5 | 5.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,334.5 | 232.5 | 5.74× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,446.0 | 425.5 | 5.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,442.5 | 424.5 | 5.75× faster |
| zeros like: dtype=int | 512 elements | 1,314.5 | 227.8 | 5.77× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,410.5 | 415.5 | 5.80× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,293.4 | 567.4 | 5.80× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,848.3 | 489.9 | 5.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,307.0 | 396.5 | 5.82× faster |
| argmax | 3 elements | 896.7 | 154.0 | 5.82× faster |
| Arguments: interp period | 8 elements | 9,673.3 | 1,657.0 | 5.84× faster |
| argmin | 3 elements | 893.3 | 152.4 | 5.86× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,457.5 | 245.0 | 5.95× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,713.0 | 11,342.8 | 5.97× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,385.3 | 897.5 | 6.00× faster |
| interp.periodic | 3 elements | 8,880.9 | 1,479.0 | 6.00× faster |
| operator.matmul | 3 elements | 776.0 | 129.0 | 6.02× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,956.5 | 823.5 | 6.02× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,319.5 | 383.5 | 6.05× faster |
| Array method: all | 3 elements | 1,042.5 | 171.6 | 6.08× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,772.3 | 11,296.1 | 6.09× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,499.5 | 410.0 | 6.10× faster |
| isclose | 1,024 elements | 17,107.7 | 2,802.7 | 6.10× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,312.0 | 378.0 | 6.12× faster |
| Output reuse: sinh | 512 × 3, float64 | 22,520.8 | 3,664.1 | 6.15× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 44,348.0 | 7,198.5 | 6.16× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,221.8 | 359.1 | 6.19× faster |
| in-place bitwise and | 3 elements | 866.5 | 140.0 | 6.19× faster |
| in-place right shift | 3 elements | 899.0 | 145.0 | 6.20× faster |
| inner | 3 elements | 734.1 | 118.4 | 6.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,631.5 | 585.0 | 6.21× faster |
| 2D vector cross product | pre-existing rows | 444.7 | 71.5 | 6.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,798.0 | 770.0 | 6.23× faster |
| tile | 1,024 elements | 2,736.2 | 437.8 | 6.25× faster |
| sum | 1,024 elements | 1,533.5 | 243.7 | 6.29× faster |
| Output reuse: take | 512 × 3, float64 | 3,656.5 | 580.8 | 6.30× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,678.0 | 740.5 | 6.32× faster |
| zeros like | 1,024 elements | 1,271.9 | 201.3 | 6.32× faster |
| ones like | 3 elements | 1,036.5 | 163.9 | 6.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,855.0 | 603.5 | 6.39× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,158.6 | 1,588.8 | 6.39× faster |
| in-place bitwise xor | 3 elements | 896.5 | 140.0 | 6.40× faster |
| allclose | 1,024 elements | 18,752.2 | 2,924.0 | 6.41× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,891.0 | 605.5 | 6.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,663.0 | 9,536.2 | 6.47× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,407.6 | 986.9 | 6.49× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,847.7 | 283.2 | 6.52× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,159.6 | 637.1 | 6.53× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,499.0 | 381.5 | 6.55× faster |
| hstack | 3 elements | 1,291.7 | 195.4 | 6.61× faster |
| ptp | 3 elements | 2,013.3 | 304.5 | 6.61× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,657.7 | 250.6 | 6.61× faster |
| Array method: mean | 3 elements | 1,994.2 | 298.8 | 6.67× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,629.4 | 542.9 | 6.69× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,592.9 | 3,522.9 | 6.70× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,776.6 | 9,363.1 | 6.70× faster |
| cumsum | 3 elements | 1,252.3 | 186.0 | 6.73× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,630.9 | 5,422.0 | 6.76× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,791.6 | 412.5 | 6.77× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,229.7 | 1,361.9 | 6.78× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,931.4 | 431.9 | 6.79× faster |
| round | 3 elements | 906.2 | 133.2 | 6.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,582.5 | 378.5 | 6.82× faster |
| Output reuse: all | 512 × 3, float64 | 8,479.9 | 1,233.3 | 6.88× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,475.0 | 359.0 | 6.89× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,563.5 | 370.5 | 6.92× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,377.0 | 342.5 | 6.94× faster |
| indices | 2 × 2 | 2,236.1 | 321.1 | 6.96× faster |
| isneginf | 3 elements | 1,198.1 | 171.7 | 6.98× faster |
| std | 1,024 elements | 10,977.4 | 1,559.9 | 7.04× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,315.9 | 611.0 | 7.06× faster |
| linspace: dtype=int64 | 8 samples | 5,736.5 | 811.4 | 7.07× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,425.0 | 342.0 | 7.09× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,797.0 | 253.4 | 7.09× faster |
| Output reuse: sum | 8 × 3, float64 | 1,922.7 | 269.1 | 7.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,639.5 | 366.0 | 7.21× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,302.0 | 319.0 | 7.22× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,649.3 | 228.1 | 7.23× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,572.0 | 355.0 | 7.25× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,472.7 | 201.9 | 7.29× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,321.0 | 317.5 | 7.31× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,194.9 | 162.9 | 7.34× faster |
| ones | 3 elements | 823.9 | 111.2 | 7.41× faster |
| 2D vector dot product | pre-existing rows | 518.5 | 69.9 | 7.42× faster |
| diagflat | 32 elements | 4,124.5 | 555.1 | 7.43× faster |
| random.uniform | 3 elements | 1,620.4 | 216.4 | 7.49× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,338.5 | 579.3 | 7.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,013.0 | 400.5 | 7.52× faster |
| Output reuse: prod | 8 × 3, float64 | 1,828.6 | 241.9 | 7.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,672.5 | 1,539.0 | 7.58× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,385.1 | 575.8 | 7.62× faster |
| Arguments: unique options | 512 elements | 31,820.7 | 4,159.8 | 7.65× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,372.1 | 4,221.4 | 7.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,461.0 | 319.5 | 7.70× faster |
| clip | 3 elements | 1,739.4 | 225.8 | 7.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,346.5 | 304.0 | 7.72× faster |
| dot | 3 elements | 539.9 | 69.9 | 7.72× faster |
| 3D vector dot product | pre-existing rows | 543.3 | 70.3 | 7.73× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,491.0 | 322.0 | 7.74× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,800.5 | 3,433.5 | 7.81× faster |
| nansum | 1,024 elements, finite/NaN | 6,935.7 | 884.0 | 7.85× faster |
| Output reuse: amin | 8 × 3, float64 | 2,063.9 | 263.0 | 7.85× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,633.8 | 206.5 | 7.91× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,473.5 | 312.0 | 7.93× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,709.5 | 1,974.0 | 7.96× faster |
| Output reuse: amax | 8 × 3, float64 | 2,086.7 | 261.8 | 7.97× faster |
| diagflat | 3 elements | 3,560.2 | 446.6 | 7.97× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,270.2 | 1,659.2 | 8.00× faster |
| Output reuse: all | 8 × 3, float64 | 1,924.4 | 240.5 | 8.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,822.0 | 600.4 | 8.03× faster |
| Output reuse: take | 8 × 3, float64 | 1,603.4 | 198.5 | 8.08× faster |
| zeros like | 3 elements | 975.2 | 120.2 | 8.11× faster |
| unique: return index | 8 elements | 4,970.0 | 611.7 | 8.12× faster |
| Output reuse: amin | 512 × 3, float64 | 18,843.4 | 2,307.4 | 8.17× faster |
| any | 3 elements | 1,786.7 | 218.5 | 8.18× faster |
| prod | 3 elements | 1,274.9 | 155.9 | 8.18× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,328.5 | 1,861.5 | 8.23× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,555.0 | 310.0 | 8.24× faster |
| mean | 1,024 elements | 2,650.7 | 318.8 | 8.31× faster |
| Output reuse: any | 8 × 3, float64 | 1,946.2 | 232.7 | 8.36× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,315.0 | 2,427.6 | 8.37× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,456.3 | 173.1 | 8.41× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,868.4 | 572.2 | 8.51× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,914.4 | 2,329.4 | 8.55× faster |
| linalg.det | 3 × 3 | 2,271.3 | 262.8 | 8.64× faster |
| Output reuse: amax | 512 × 3, float64 | 18,846.8 | 2,163.7 | 8.71× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,892.5 | 560.2 | 8.73× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,562.5 | 291.5 | 8.79× faster |
| determinant | 3 × 3 | 2,345.7 | 262.7 | 8.93× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,861.6 | 542.9 | 8.95× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,767.4 | 196.5 | 8.99× faster |
| 2D vector squared length | pre-existing rows | 589.1 | 64.4 | 9.15× faster |
| linspace: dtype=float64 | 8 samples | 4,916.6 | 536.5 | 9.16× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,723.0 | 3,127.0 | 9.19× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,777.0 | 628.8 | 9.19× faster |
| isposinf | 3 elements | 1,564.5 | 169.8 | 9.21× faster |
| 3D vector squared length | pre-existing rows | 589.9 | 64.0 | 9.22× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,378.7 | 2,209.9 | 9.22× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,844.4 | 2,146.4 | 9.25× faster |
| cumprod | 3 elements | 1,273.0 | 137.6 | 9.25× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,389.0 | 2,203.1 | 9.25× faster |
| squared length | 3 elements | 591.7 | 63.9 | 9.26× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,458.7 | 2,309.9 | 9.29× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,542.2 | 165.4 | 9.32× faster |
| linspace: dtype=bool | 8 samples | 5,428.0 | 563.5 | 9.63× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 62,912.7 | 6,514.9 | 9.66× faster |
| any | 1,024 elements | 2,104.0 | 217.6 | 9.67× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,761.6 | 181.2 | 9.72× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,912.4 | 195.3 | 9.79× faster |
| Output reuse: prod | 512 × 3, float64 | 8,630.2 | 874.2 | 9.87× faster |
| linspace: endpoint=False | 8 samples | 4,011.3 | 400.3 | 10.02× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,916.7 | 6,461.7 | 10.05× faster |
| Output reuse: any | 512 × 3, float64 | 7,625.6 | 735.6 | 10.37× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,382.4 | 5,776.3 | 10.45× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,823.2 | 6,565.3 | 10.48× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,434.8 | 5,751.4 | 10.51× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,356.0 | 6,514.0 | 10.65× faster |
| linspace: retstep=True | 8 samples | 4,640.3 | 434.0 | 10.69× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,373.5 | 594.9 | 10.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,363.4 | 5,702.6 | 10.76× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,047.3 | 5,797.2 | 10.88× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,918.9 | 267.6 | 10.91× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,929.9 | 267.3 | 10.96× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,297.1 | 5,771.7 | 10.97× faster |
| sum | 3 elements | 1,257.7 | 113.5 | 11.08× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,719.1 | 5,739.2 | 11.10× faster |
| amax | 3 elements | 1,225.3 | 110.2 | 11.12× faster |
| amin | 3 elements | 1,233.4 | 110.3 | 11.18× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,919.6 | 260.9 | 11.19× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,059.6 | 5,720.6 | 11.20× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,168.4 | 193.3 | 11.22× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,410.0 | 1,365.0 | 11.29× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,373.0 | 1,360.5 | 11.30× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,658.5 | 1,111.5 | 11.39× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,957.4 | 344.9 | 11.47× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,947.9 | 341.8 | 11.55× faster |
| mean | 3 elements | 2,207.7 | 189.9 | 11.63× faster |
| tile | 3 elements | 2,259.9 | 192.7 | 11.73× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,413.0 | 2,472.0 | 11.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,634.0 | 1,061.0 | 11.91× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,681.0 | 2,311.5 | 11.98× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,338.4 | 1,346.3 | 12.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,893.0 | 1,061.5 | 12.15× faster |
| nansum | 3 elements, finite/NaN | 3,605.3 | 295.6 | 12.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,423.5 | 1,015.0 | 12.24× faster |
| roll | 1,024 elements | 6,129.8 | 494.2 | 12.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,700.0 | 1,087.0 | 12.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,689.0 | 1,065.5 | 12.85× faster |
| argwhere | 3 elements | 1,942.5 | 149.4 | 13.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,596.5 | 1,043.0 | 13.04× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,450.9 | 5,690.9 | 13.08× faster |
| linalg.norm | 3 elements | 1,041.9 | 79.1 | 13.17× faster |
| distance | 3 elements | 1,552.5 | 117.0 | 13.27× faster |
| 2D vector length (norm) | pre-existing rows | 1,052.2 | 78.7 | 13.37× faster |
| 3D vector length (norm) | pre-existing rows | 1,057.7 | 79.1 | 13.37× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,620.5 | 1,015.5 | 13.41× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,912.5 | 366.0 | 13.42× faster |
| unique: axis=0, return counts | 512 × 2 | 198,937.5 | 14,699.2 | 13.53× faster |
| 3D vector distance | pre-existing rows | 1,599.2 | 117.1 | 13.66× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,908.1 | 212.7 | 13.67× faster |
| 2D vector distance | pre-existing rows | 1,599.6 | 115.9 | 13.80× faster |
| squared distance | 3 elements | 1,010.5 | 73.2 | 13.80× faster |
| all | 3 elements | 1,725.4 | 124.5 | 13.86× faster |
| random.seed | seed value | 1,367.2 | 98.3 | 13.91× faster |
| 3D vector squared distance | pre-existing rows | 1,024.0 | 73.2 | 13.99× faster |
| 2D vector squared distance | pre-existing rows | 1,016.3 | 71.7 | 14.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,011.5 | 1,048.0 | 14.32× faster |
| unique: axis=0, return index | 512 × 2 | 209,641.1 | 14,521.5 | 14.44× faster |
| Output reuse: mean | 8 × 3, float64 | 3,918.1 | 270.4 | 14.49× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 280,668.0 | 19,187.4 | 14.63× faster |
| normalize | 3 elements | 1,783.8 | 120.8 | 14.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,120.5 | 1,022.0 | 14.80× faster |
| random.randint | 3 elements | 4,051.0 | 272.5 | 14.87× faster |
| roll | 3 elements | 5,427.8 | 364.9 | 14.87× faster |
| unravel index | 1,024 elements | 15,385.3 | 1,029.2 | 14.95× faster |
| 3D vector normalization | pre-existing rows | 1,808.8 | 120.7 | 14.99× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,045.0 | 803.0 | 15.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,675.0 | 311.0 | 15.03× faster |
| 2D vector normalization | pre-existing rows | 1,824.5 | 121.2 | 15.05× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 231,721.8 | 14,992.3 | 15.46× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,054.5 | 773.5 | 15.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,029.5 | 760.5 | 15.82× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,632.7 | 166.1 | 15.85× faster |
| Output reuse: std | 8 × 3, float64 | 10,030.3 | 624.7 | 16.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,975.0 | 730.5 | 16.39× faster |
| Output reuse: var | 8 × 3, float64 | 9,549.6 | 577.5 | 16.54× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,020.0 | 785.5 | 16.58× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,999.5 | 779.0 | 16.69× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,201.3 | 188.0 | 17.03× faster |
| linspace | 3 elements | 4,311.1 | 251.9 | 17.11× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,202.7 | 3,532.5 | 17.33× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,596.7 | 3,541.5 | 17.39× faster |
| nanmin | 3 elements, finite/NaN | 2,539.1 | 143.6 | 17.68× faster |
| Arguments: unique equal nan | 8 elements | 8,985.7 | 506.0 | 17.76× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,682.6 | 3,516.2 | 17.83× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,381.1 | 3,491.7 | 17.87× faster |
| unique: return counts | 8 elements | 9,270.0 | 517.6 | 17.91× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,151.0 | 732.5 | 17.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,074.0 | 728.0 | 17.96× faster |
| nanmax | 3 elements, finite/NaN | 2,538.9 | 140.5 | 18.07× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,930.0 | 822.0 | 18.16× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,753.5 | 567.5 | 18.95× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,969.7 | 261.2 | 19.03× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,115.0 | 559.5 | 19.87× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,932.0 | 496.9 | 19.99× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,387.1 | 2,890.2 | 20.20× faster |
| Array protocol: contains | 3 int64 elements | 1,362.0 | 67.1 | 20.30× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,550.0 | 516.0 | 20.45× faster |
| Arguments: var correction | 8 × 3, float64 | 9,736.1 | 460.5 | 21.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,807.5 | 509.0 | 21.23× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,402.3 | 841.0 | 21.88× faster |
| Arguments: std correction | 8 × 3, float64 | 10,234.7 | 453.0 | 22.59× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,944.0 | 439.3 | 22.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,429.5 | 501.5 | 22.79× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,336.3 | 445.7 | 23.19× faster |
| Arguments: unique options | 8 elements | 19,478.6 | 780.7 | 24.95× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,053.0 | 499.5 | 26.13× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,235.0 | 499.5 | 26.50× faster |
| unique | 3 elements | 7,304.0 | 273.9 | 26.67× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,443.0 | 541.5 | 26.67× faster |
| isclose | 3 elements | 13,551.2 | 505.5 | 26.81× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,395.5 | 519.5 | 27.71× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,500.6 | 2,013.7 | 28.55× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,926.0 | 2,026.5 | 28.58× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,837.7 | 1,989.4 | 29.58× faster |
| std | 3 elements | 9,498.4 | 292.7 | 32.45× faster |
| allclose | 3 elements | 15,130.4 | 355.6 | 42.55× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,840.8 | 911.9 | 49.17× faster |
| unique: axis=0, return index | 8 × 2 | 34,490.7 | 699.6 | 49.30× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,360.6 | 958.5 | 55.67× faster |
| unique: axis=0, return counts | 8 × 2 | 40,899.0 | 719.2 | 56.87× faster |
| 3D vector cross product | pre-existing rows | 14,927.8 | 126.8 | 117.73× faster |
| cross | 3 elements | 15,027.2 | 127.0 | 118.32× faster |
| Array protocol: repr | 3 int64 elements | 19,468.9 | 102.2 | 190.50× faster |
| coplanar | 4 points | 19,779.2 | 68.0 | 290.87× faster |
| coplanar | 1,024 points | 1,069,554.9 | 2,324.3 | 460.16× faster |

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

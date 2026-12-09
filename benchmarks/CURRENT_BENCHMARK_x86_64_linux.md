# nvarray full benchmark (x86_64, linux)

**2026-12-09 14:59 MST** · **4018 benchmark measurements** · **2009 NumPy comparisons**

nvarray faster than NumPy: **1887/2009**
Median nvarray vs NumPy: **2.50× faster** · Average nvarray vs NumPy: **3.99× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| floor **NumPy wins** | 1,024 elements | 717.6 | 3,753.2 | 5.23× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 800.1 | 2,890.0 | 3.61× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 835.0 | 2,440.0 | 2.92× slower |
| ceil **NumPy wins** | 1,024 elements | 606.4 | 1,678.3 | 2.77× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 840.0 | 2,295.1 | 2.73× slower |
| rint **NumPy wins** | 1,024 elements | 668.5 | 1,739.0 | 2.60× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 835.0 | 2,050.0 | 2.46× slower |
| trunc **NumPy wins** | 1,024 elements | 696.5 | 1,494.5 | 2.15× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,490.1 | 3,045.1 | 2.04× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 3,300.5 | 1.83× slower |
| isfinite **NumPy wins** | 1,024 elements | 607.5 | 1,080.5 | 1.78× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,344.1 | 10,491.6 | 1.65× slower |
| integer multiply **NumPy wins** | 1,024 elements, int64 | 742.5 | 1,221.2 | 1.64× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,210.0 | 3,630.1 | 1.64× slower |
| concatenate unequal 2D shapes **NumPy wins** | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 1,600.0 | 1.60× slower |
| 2D sin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,000.0 | 1,600.0 | 1.60× slower |
| true divide **NumPy wins** | 1,024 elements | 946.7 | 1,477.5 | 1.56× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,200.5 | 3,400.0 | 1.55× slower |
| minimum **NumPy wins** | 1,024 elements | 680.6 | 1,037.5 | 1.52× slower |
| maximum **NumPy wins** | 1,024 elements | 690.8 | 1,051.0 | 1.52× slower |
| fmin **NumPy wins** | 1,024 elements | 731.0 | 1,111.5 | 1.52× slower |
| divide **NumPy wins** | 1,024 elements | 978.8 | 1,484.6 | 1.52× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 650.0 | 980.0 | 1.51× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 3,910.1 | 5,890.1 | 1.51× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,415.0 | 2,100.1 | 1.48× slower |
| fmin.different **NumPy wins** | 1,024 elements | 738.5 | 1,089.5 | 1.48× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,430.0 | 2,065.0 | 1.44× slower |
| left shift **NumPy wins** | 1,024 elements | 676.7 | 962.8 | 1.42× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 620.0 | 880.1 | 1.42× slower |
| fmax **NumPy wins** | 1,024 elements | 760.0 | 1,078.5 | 1.42× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 690.0 | 960.0 | 1.39× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 850.0 | 1,160.0 | 1.36× slower |
| round **NumPy wins** | 1,024 elements | 1,253.4 | 1,708.4 | 1.36× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 865.0 | 1,160.0 | 1.34× slower |
| random.uniform **NumPy wins** | 1,024 elements | 8,000.1 | 10,603.1 | 1.33× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,630.2 | 18,050.4 | 1.32× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 9,943.2 | 13,035.1 | 1.31× slower |
| not equal **NumPy wins** | 1,024 elements | 532.0 | 696.3 | 1.31× slower |
| isnan **NumPy wins** | 1,024 elements | 557.0 | 723.5 | 1.30× slower |
| right shift **NumPy wins** | 1,024 elements | 772.1 | 995.3 | 1.29× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,816.0 | 4,857.1 | 1.27× slower |
| Output reuse: divide **NumPy wins** | 512 × 3, float64 | 1,490.1 | 1,880.1 | 1.26× slower |
| bincount **NumPy wins** | 1,024 elements | 1,317.5 | 1,654.0 | 1.26× slower |
| less **NumPy wins** | 1,024 elements | 558.5 | 696.1 | 1.25× slower |
| greater **NumPy wins** | 1,024 elements | 555.4 | 691.3 | 1.24× slower |
| equal **NumPy wins** | 1,024 elements | 561.0 | 698.0 | 1.24× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 10,480.1 | 13,035.6 | 1.24× slower |
| less equal **NumPy wins** | 1,024 elements | 570.4 | 708.9 | 1.24× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,500.0 | 22,601.0 | 1.22× slower |
| around **NumPy wins** | 1,024 elements | 1,443.0 | 1,757.0 | 1.22× slower |
| isinf **NumPy wins** | 1,024 elements | 585.0 | 712.0 | 1.22× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,903.0 | 4,747.1 | 1.22× slower |
| greater equal **NumPy wins** | 1,024 elements | 572.0 | 693.3 | 1.21× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 892.3 | 1,080.5 | 1.21× slower |
| negative **NumPy wins** | 1,024 elements | 563.9 | 682.8 | 1.21× slower |
| vecdot **NumPy wins** | 1,024 elements | 863.0 | 1,041.0 | 1.21× slower |
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 705.0 | 840.0 | 1.19× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,200.0 | 22,800.0 | 1.19× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,660.3 | 17,380.4 | 1.19× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 580.4 | 686.1 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,500.0 | 22,800.0 | 1.17× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 1,111.7 | 1,292.8 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,300.0 | 22,401.0 | 1.16× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 4,000.0 | 4,600.0 | 1.15× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 590.4 | 678.1 | 1.15× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 591.7 | 679.1 | 1.15× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 4,100.0 | 4,700.0 | 1.15× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 62,365.7 | 71,285.8 | 1.14× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,773.0 | 3,151.2 | 1.14× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 24,700.5 | 27,800.0 | 1.13× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 24,800.0 | 27,800.0 | 1.12× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 17,010.4 | 19,020.4 | 1.12× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 860.0 | 960.0 | 1.12× slower |
| integer negative **NumPy wins** | 1,024 elements, int64 | 514.5 | 574.3 | 1.12× slower |
| signbit **NumPy wins** | 1,024 elements | 592.0 | 660.0 | 1.11× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 615.6 | 681.8 | 1.11× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 623.4 | 687.5 | 1.10× slower |
| integer maximum **NumPy wins** | 1,024 elements, int64 | 633.4 | 697.6 | 1.10× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 875.0 | 960.0 | 1.10× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,520.1 | 1,660.1 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 25,600.0 | 27,701.0 | 1.08× slower |
| square **NumPy wins** | 1,024 elements | 640.5 | 692.5 | 1.08× slower |
| invert **NumPy wins** | 1,024 elements | 557.1 | 599.5 | 1.08× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 25,601.0 | 27,501.0 | 1.07× slower |
| 2D std reduction **NumPy wins** | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,000.0 | 24,700.5 | 1.07× slower |
| add **NumPy wins** | 1,024 elements | 682.9 | 730.5 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,400.5 | 17,500.0 | 1.07× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 28,400.0 | 30,300.0 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,500.0 | 17,600.5 | 1.07× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 65,260.8 | 69,560.8 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 79.5 | 84.5 | 1.06× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 648.7 | 688.4 | 1.06× slower |
| integer operator.absolute **NumPy wins** | 1,024 elements, int64 | 632.8 | 671.2 | 1.06× slower |
| multiply **NumPy wins** | 1,024 elements | 710.6 | 753.2 | 1.06× slower |
| Arguments: bincount weights **NumPy wins** | 512 elements | 1,000.1 | 1,060.0 | 1.06× slower |
| divmod **NumPy wins** | 1,024 elements | 9,794.4 | 10,360.6 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 79.5 | 84.0 | 1.06× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 652.6 | 688.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 79.5 | 83.5 | 1.05× slower |
| floor divide **NumPy wins** | 1,024 elements | 9,067.2 | 9,477.5 | 1.05× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 663.1 | 691.9 | 1.04× slower |
| integer operator.not equal **NumPy wins** | 1,024 elements, int64 | 650.8 | 677.7 | 1.04× slower |
| Output reuse: square **NumPy wins** | 512 × 3, float64 | 800.0 | 830.1 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.0 | 85.0 | 1.04× slower |
| subtract **NumPy wins** | 1,024 elements | 720.4 | 746.0 | 1.04× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 664.4 | 686.5 | 1.03× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,900.5 | 17,400.0 | 1.03× slower |
| bitwise not **NumPy wins** | 1,024 elements | 558.0 | 571.0 | 1.02× slower |
| logical and **NumPy wins** | 1,024 elements | 1,627.0 | 1,661.3 | 1.02× slower |
| bitwise or **NumPy wins** | 1,024 elements | 665.3 | 677.1 | 1.02× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,000.0 | 17,300.5 | 1.02× slower |
| power **NumPy wins** | 1,024 elements | 15,343.2 | 15,487.2 | 1.01× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,030.3 | 12,140.3 | 1.01× slower |
| bitwise and **NumPy wins** | 1,024 elements | 676.4 | 682.2 | 1.01× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 69,360.8 | 69,805.8 | 1.01× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,850.0 | 8,900.0 | 1.01× slower |
| logical not **NumPy wins** | 1,024 elements | 1,078.0 | 1,082.6 | 1.00× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 557.5 | 558.7 | 1.00× slower |
| pow **NumPy wins** | 1,024 elements | 15,368.2 | 15,399.2 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 48.9 | 48.9 | same speed |
| Output reuse: log | 8 × 3, float64 | 520.0 | 520.0 | same speed |
| Output reuse: log2 | 8 × 3, float64 | 520.0 | 520.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 54.4 | 54.3 | 1.00× faster |
| Output reuse: power | 512 × 3, float64 | 22,880.4 | 22,720.5 | 1.01× faster |
| bitwise xor | 1,024 elements | 678.2 | 671.6 | 1.01× faster |
| integer operator.power | 1,024 elements, int64 | 2,037.6 | 2,010.1 | 1.01× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,680.1 | 3,630.1 | 1.01× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,350.5 | 17,100.0 | 1.01× faster |
| integer minimum | 1,024 elements, int64 | 708.2 | 697.9 | 1.01× faster |
| integer pow | 1,024 elements, int64 | 2,027.9 | 1,996.4 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,100.5 | 21,755.4 | 1.02× faster |
| integer operator.invert | 1,024 elements, int64 | 557.0 | 548.3 | 1.02× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 17,600.0 | 17,300.0 | 1.02× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 520.0 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 25,901.0 | 25,400.0 | 1.02× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 17,700.0 | 17,300.0 | 1.02× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,500.0 | 17,100.0 | 1.02× faster |
| integer operator.less | 1,024 elements, int64 | 696.4 | 680.2 | 1.02× faster |
| linalg.norm | 1,024 elements | 1,291.3 | 1,256.8 | 1.03× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,620.0 | 1,575.0 | 1.03× faster |
| integer operator.greater | 1,024 elements, int64 | 695.0 | 675.5 | 1.03× faster |
| integer operator.less equal | 1,024 elements, int64 | 700.0 | 679.7 | 1.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,650.0 | 1,600.0 | 1.03× faster |
| logical xor | 1,024 elements | 1,632.7 | 1,579.4 | 1.03× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 71,565.8 | 69,175.7 | 1.03× faster |
| integer power | 1,024 elements, int64 | 2,071.6 | 2,002.2 | 1.03× faster |
| Output reuse: log1p | 8 × 3, float64 | 560.0 | 540.0 | 1.04× faster |
| Output reuse: exp | 8 × 3, float64 | 520.0 | 500.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 205.0 | 196.7 | 1.04× faster |
| integer operator.negative | 1,024 elements, int64 | 611.2 | 586.1 | 1.04× faster |
| integer remainder | 1,024 elements, int64 | 8,376.3 | 7,999.3 | 1.05× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,386.8 | 8,002.5 | 1.05× faster |
| integer mod | 1,024 elements, int64 | 8,445.2 | 8,003.2 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,400.0 | 8,900.5 | 1.06× faster |
| Output reuse: arctan | 8 × 3, float64 | 540.0 | 510.0 | 1.06× faster |
| in-place mod | 1,024 elements | 8,900.0 | 8,400.0 | 1.06× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 1,600.0 | 1.06× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,235.0 | 2,100.0 | 1.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,700.0 | 14,750.5 | 1.06× faster |
| Output reuse: negative | 512 × 3, float64 | 810.0 | 760.0 | 1.07× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 3,650.5 | 1.07× faster |
| absolute | 1,024 elements | 588.4 | 549.8 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,169.9 | 71,152.4 | 1.07× faster |
| zeros | 1,024 elements | 305.6 | 285.4 | 1.07× faster |
| integer operator.greater equal | 1,024 elements, int64 | 727.1 | 679.0 | 1.07× faster |
| integer subtract | 1,024 elements, int64 | 654.5 | 609.4 | 1.07× faster |
| abs | 1,024 elements | 590.9 | 549.8 | 1.07× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 76,064.9 | 70,506.9 | 1.08× faster |
| Output reuse: abs | 512 × 3, float64 | 810.0 | 750.0 | 1.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 3,600.0 | 1.08× faster |
| Arguments: array copy | 8 × 3, float64 | 130.0 | 120.0 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 130.0 | 120.0 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 130.0 | 120.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 130.0 | 120.0 | 1.08× faster |
| Array method: tolist | 3 elements | 125.7 | 115.2 | 1.09× faster |
| empty | 1,024 elements | 187.8 | 171.9 | 1.09× faster |
| Array method: tobytes | 3 elements | 93.4 | 85.3 | 1.09× faster |
| sqrt | 1,024 elements | 1,176.0 | 1,073.2 | 1.10× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.1 | 510.1 | 1.10× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 3,550.0 | 1.10× faster |
| integer add | 1,024 elements, int64 | 652.0 | 590.5 | 1.10× faster |
| power | 3 elements | 403.6 | 365.3 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 278.0 | 249.9 | 1.11× faster |
| normalize | 1,024 elements | 2,955.5 | 2,655.1 | 1.11× faster |
| Output reuse: less equal | 512 × 3, float64 | 880.0 | 790.0 | 1.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 3,500.0 | 1.11× faster |
| pow | 3 elements | 405.1 | 363.3 | 1.12× faster |
| Output reuse: greater equal | 512 × 3, float64 | 860.0 | 770.1 | 1.12× faster |
| sign | 1,024 elements | 1,185.7 | 1,058.1 | 1.12× faster |
| Array method: transpose | 3 elements | 222.5 | 198.5 | 1.12× faster |
| operator.floordiv | 1,024 elements | 8,968.0 | 7,982.0 | 1.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Output reuse: sign | 512 × 3, float64 | 1,740.1 | 1,540.0 | 1.13× faster |
| Output reuse: multiply | 512 × 3, float64 | 995.0 | 880.0 | 1.13× faster |
| Array method: tolist | 1,024 elements | 13,989.2 | 12,370.1 | 1.13× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 3,000.0 | 1.13× faster |
| Array method: transpose | 1,024 elements | 221.0 | 195.0 | 1.13× faster |
| Array method: astype | 1,024 elements | 792.6 | 697.5 | 1.14× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,380.0 | 1,210.0 | 1.14× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,650.0 | 6,700.0 | 1.14× faster |
| interp | 1,024 elements | 6,540.6 | 5,715.1 | 1.14× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 3,400.0 | 1.15× faster |
| count nonzero | 1,024 elements | 843.0 | 731.0 | 1.15× faster |
| Output reuse: log10 | 8 × 3, float64 | 600.0 | 520.0 | 1.15× faster |
| mod | 3 elements | 384.7 | 332.8 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 199.5 | 172.0 | 1.16× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,050.0 | 905.1 | 1.16× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 16,300.5 | 14,000.5 | 1.16× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 1,800.0 | 1.17× faster |
| Arguments: astype dtype | 8 × 3, float64 | 350.0 | 300.0 | 1.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 3,500.0 | 1.17× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,400.0 | 6,300.0 | 1.17× faster |
| trunc | 3 elements | 369.5 | 314.0 | 1.18× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 510.0 | 430.0 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,900.0 | 7,500.0 | 1.19× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,800.0 | 3,200.0 | 1.19× faster |
| square | 3 elements | 361.0 | 304.0 | 1.19× faster |
| floor divide | 3 elements | 384.6 | 323.6 | 1.19× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,000.1 | 840.0 | 1.19× faster |
| mod | 1,024 elements | 8,079.1 | 6,785.3 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 63,674.8 | 53,455.7 | 1.19× faster |
| remainder | 1,024 elements | 8,076.1 | 6,775.9 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 167.5 | 140.5 | 1.19× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,110.1 | 930.0 | 1.19× faster |
| remainder | 3 elements | 383.8 | 320.7 | 1.20× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| float64 | scalar 1,024 | 125.0 | 104.0 | 1.20× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,120.0 | 930.0 | 1.20× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,120.0 | 930.0 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 3,400.0 | 1.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,350.0 | 3,600.0 | 1.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,700.0 | 7,200.0 | 1.21× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,330.1 | 1,100.0 | 1.21× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,600.0 | 17,850.0 | 1.21× faster |
| float64 | scalar 3 | 123.5 | 102.0 | 1.21× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,240.0 | 1,020.0 | 1.22× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,900.0 | 7,300.0 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,100.0 | 7,400.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 183.1 | 148.6 | 1.23× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,420.0 | 1,150.0 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 3,400.0 | 1.24× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 340.0 | 1.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 3,150.0 | 1.24× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,390.0 | 1,120.1 | 1.24× faster |
| Array method: ravel | 3 elements | 129.0 | 103.8 | 1.24× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 721.9 | 580.7 | 1.24× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,280.1 | 1,830.0 | 1.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,100.0 | 7,300.0 | 1.25× faster |
| nvarray | 1,024 elements | 276.9 | 222.1 | 1.25× faster |
| operator.xor | 1,024 elements | 1,167.5 | 935.9 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: add | 512 × 3, float64 | 1,065.1 | 850.1 | 1.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,450.0 | 17,900.0 | 1.25× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,850.5 | 17,400.0 | 1.26× faster |
| integer operator.add | 1,024 elements, int64 | 721.4 | 573.9 | 1.26× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,320.0 | 1,050.0 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,100.1 | 9,620.1 | 1.26× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,300.5 | 22,500.0 | 1.26× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 3,100.0 | 1.26× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 3,100.0 | 1.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,200.0 | 7,300.0 | 1.26× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 4,600.5 | 1.26× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 4,600.0 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,805.1 | 10,140.1 | 1.26× faster |
| Arguments: empty like shape | 8 × 3, float64 | 380.0 | 300.0 | 1.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,600.0 | 1.27× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 736.2 | 579.3 | 1.27× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,357.2 | 16,002.7 | 1.27× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,200.0 | 3,300.0 | 1.27× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,232.9 | 2,527.4 | 1.28× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 320.0 | 1.28× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| empty | 3 elements | 163.8 | 127.3 | 1.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 3,100.0 | 1.29× faster |
| Output reuse: square | 8 × 3, float64 | 400.0 | 310.0 | 1.29× faster |
| arange | 1,024 elements | 677.8 | 524.6 | 1.29× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,500.0 | 2,700.0 | 1.30× faster |
| interp.periodic | 1,024 elements | 39,571.5 | 30,297.9 | 1.31× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 510.0 | 390.0 | 1.31× faster |
| Output reuse: sinh | 8 × 3, float64 | 680.0 | 520.0 | 1.31× faster |
| sqrt out | 512 elements | 800.0 | 610.0 | 1.31× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 840.1 | 640.0 | 1.31× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 3,500.0 | 1.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,450.5 | 17,800.5 | 1.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,900.0 | 2,200.0 | 1.32× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,948.3 | 52,281.1 | 1.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,500.0 | 1.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,550.5 | 16,300.5 | 1.32× faster |
| Arguments: take wrap | 8 × 3, float64 | 910.0 | 685.1 | 1.33× faster |
| Array method: ravel | 1,024 elements | 129.4 | 96.9 | 1.34× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,050.0 | 1,530.1 | 1.34× faster |
| logical or | 1,024 elements | 1,619.4 | 1,205.8 | 1.34× faster |
| Output reuse: stack | 512 × 3, float64 | 7,360.2 | 5,455.1 | 1.35× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 21,168.3 | 15,675.2 | 1.35× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,880.3 | 9,520.1 | 1.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,800.0 | 1.36× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Arguments: take clip | 8 × 3, float64 | 910.0 | 670.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,850.0 | 7,250.0 | 1.36× faster |
| integer true divide | 1,024 elements, int64 | 2,342.5 | 1,721.6 | 1.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,000.0 | 2,200.0 | 1.36× faster |
| Arguments: astype copy | 8 × 3, float64 | 150.0 | 110.0 | 1.36× faster |
| Arguments: astype copy | 512 × 3, float64 | 150.0 | 110.0 | 1.36× faster |
| integer operator.multiply | 1,024 elements, int64 | 820.6 | 601.5 | 1.36× faster |
| integer operator.subtract | 1,024 elements, int64 | 781.5 | 572.3 | 1.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,600.0 | 4,100.0 | 1.37× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,700.0 | 16,600.0 | 1.37× faster |
| Output reuse: cos | 8 × 3, float64 | 520.0 | 380.0 | 1.37× faster |
| Arguments: tobytes order | 512 × 3, float64 | 890.0 | 650.0 | 1.37× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,260.0 | 1,650.0 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| integer divide | 1,024 elements, int64 | 2,371.4 | 1,715.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,100.0 | 7,300.0 | 1.38× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 3,100.0 | 1.39× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,900.0 | 2,800.0 | 1.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,500.0 | 1.40× faster |
| fromiter | 1,024 elements | 23,419.8 | 16,725.2 | 1.40× faster |
| nvarray | 3 elements | 167.6 | 119.6 | 1.40× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,388.6 | 1,700.8 | 1.40× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,250.0 | 890.0 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,350.5 | 15,900.0 | 1.41× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 376.1 | 267.2 | 1.41× faster |
| integer floor divide | 1,024 elements, int64 | 8,881.1 | 6,306.9 | 1.41× faster |
| repeat | 1,024 elements | 2,568.0 | 1,820.5 | 1.41× faster |
| unique | 1,024 elements | 14,204.5 | 10,056.8 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,250.5 | 2,300.0 | 1.41× faster |
| Output reuse: clip | 512 × 3, float64 | 2,790.0 | 1,965.1 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,800.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: fromiter count | 512 Python integers | 11,220.2 | 7,805.1 | 1.44× faster |
| Output reuse: floor divide | 8 × 3, float64 | 820.1 | 570.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,250.0 | 1.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.5 | 3,400.0 | 1.44× faster |
| frombuffer.writable | 1,024 elements | 246.5 | 171.0 | 1.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,800.0 | 16,500.5 | 1.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,800.0 | 13,700.0 | 1.45× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,080.2 | 4,895.1 | 1.45× faster |
| zeros | 3 elements | 203.8 | 140.9 | 1.45× faster |
| Output reuse: sin | 8 × 3, float64 | 540.0 | 370.0 | 1.46× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,100.0 | 16,501.0 | 1.46× faster |
| Array protocol: iter | 1,024 int64 elements | 26,064.8 | 17,829.2 | 1.46× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,510.0 | 1,030.1 | 1.47× faster |
| Array method: reshape | 3 elements | 184.2 | 125.6 | 1.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,600.5 | 12,000.0 | 1.47× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,150.0 | 3,500.0 | 1.47× faster |
| Output reuse: arccos | 8 × 3, float64 | 560.0 | 380.0 | 1.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,450.0 | 12,500.0 | 1.48× faster |
| empty like | 1,024 elements | 323.0 | 218.5 | 1.48× faster |
| frombuffer | 1,024 elements | 247.0 | 167.0 | 1.48× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 2,700.0 | 1.48× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,060.0 | 1,390.0 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,900.0 | 3,300.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,050.0 | 3,400.0 | 1.49× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 3,500.0 | 1.49× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,500.0 | 15,800.0 | 1.49× faster |
| where(condition): 1d | 8 elements | 380.0 | 255.0 | 1.49× faster |
| squeeze | 1 × 3 | 287.5 | 192.5 | 1.49× faster |
| Arguments: take clip | 512 × 3, float64 | 2,485.0 | 1,660.0 | 1.50× faster |
| Array method: prod | 1,024 elements | 1,772.0 | 1,183.0 | 1.50× faster |
| frombuffer.writable | 3 elements | 246.5 | 164.5 | 1.50× faster |
| Arguments: empty like shape | 512 × 3, float64 | 450.0 | 300.1 | 1.50× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,010.1 | 3,340.1 | 1.50× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 3,600.0 | 1.50× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,600.0 | 13,050.5 | 1.50× faster |
| Array protocol: reversed | 1,024 int64 elements | 27,066.8 | 17,981.2 | 1.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,000.0 | 12,600.0 | 1.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,200.0 | 4,100.0 | 1.51× faster |
| Output reuse: power | 8 × 3, float64 | 1,000.0 | 660.0 | 1.52× faster |
| hypot | 1,024 elements | 10,060.1 | 6,636.5 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,800.0 | 2,500.0 | 1.52× faster |
| copysign | 1,024 elements | 1,271.0 | 834.5 | 1.52× faster |
| iterable | 3 elements | 121.5 | 79.5 | 1.53× faster |
| Output reuse: isfinite | 512 × 3, float64 | 705.1 | 460.1 | 1.53× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,395.1 | 910.0 | 1.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,400.0 | 12,650.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,900.0 | 5,800.0 | 1.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,100.5 | 15,700.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 2,800.0 | 1.54× faster |
| imag | 1,024 elements | 391.0 | 254.5 | 1.54× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,700.1 | 3,050.1 | 1.54× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,569.4 | 2,308.7 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.5 | 3,100.0 | 1.55× faster |
| random.seed | seed value | 1,517.0 | 976.5 | 1.55× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,700.0 | 5,600.0 | 1.55× faster |
| atleast 1d | 3 elements | 249.0 | 160.0 | 1.56× faster |
| atleast 1d | 1,024 elements | 249.0 | 160.0 | 1.56× faster |
| frombuffer | 3 elements | 247.0 | 158.5 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,900.0 | 2,500.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,750.5 | 5,600.0 | 1.56× faster |
| concatenate | 1,024 elements | 1,082.5 | 692.5 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,500.0 | 13,100.0 | 1.56× faster |
| iterable | 1,024 elements | 124.5 | 79.5 | 1.57× faster |
| Output reuse: tan | 8 × 3, float64 | 580.0 | 370.0 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,450.5 | 12,400.5 | 1.57× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,900.0 | 16,501.0 | 1.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,400.0 | 2,800.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,350.5 | 3,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,100.0 | 2,600.0 | 1.58× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 820.1 | 520.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,201.0 | 14,700.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,800.0 | 13,800.0 | 1.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,100.0 | 16,500.0 | 1.58× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| Arguments: transpose axes | 512 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| Array method: copy | 1,024 elements | 457.2 | 287.5 | 1.59× faster |
| take | 1,024 elements | 2,086.5 | 1,307.0 | 1.60× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,280.1 | 800.1 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 2,500.0 | 1.60× faster |
| isneginf | 1,024 elements | 1,773.5 | 1,107.0 | 1.60× faster |
| Arguments: transpose axes | 8 × 3, float64 | 465.0 | 290.0 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,700.0 | 12,900.0 | 1.60× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,950.1 | 2,460.1 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,500.0 | 14,000.5 | 1.61× faster |
| unique: return index | 512 elements | 14,055.2 | 8,740.1 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,350.5 | 2,700.0 | 1.61× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,480.1 | 3,400.1 | 1.61× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,275.0 | 790.0 | 1.61× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,600.0 | 15,800.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,400.0 | 5,800.0 | 1.62× faster |
| Arguments: fromiter count | 8 Python integers | 730.0 | 450.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,550.5 | 14,500.0 | 1.62× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| Array method: flatten | 1,024 elements | 402.3 | 247.4 | 1.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 3,300.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,700.0 | 15,700.0 | 1.64× faster |
| Array method: copy | 3 elements | 276.4 | 168.7 | 1.64× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,050.0 | 640.0 | 1.64× faster |
| Array method: flatten | 3 elements | 238.6 | 145.3 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 850.0 | 1.65× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,570.1 | 1,560.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| concatenate | 3 elements | 601.0 | 363.0 | 1.66× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,150.5 | 2,500.0 | 1.66× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,650.0 | 3,400.0 | 1.66× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 2,750.5 | 1.67× faster |
| Output reuse: take | 8 × 3, float64 | 1,440.0 | 860.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,550.0 | 2,700.0 | 1.69× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,605.1 | 1,545.1 | 1.69× faster |
| copysign | 3 elements | 385.5 | 228.5 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,050.0 | 2,400.5 | 1.69× faster |
| Output reuse: remainder | 8 × 3, float64 | 810.0 | 480.0 | 1.69× faster |
| empty like | 3 elements | 283.0 | 167.5 | 1.69× faster |
| Output reuse: invert | 8 × 3, int64 | 390.0 | 230.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,750.0 | 2,800.0 | 1.70× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,190.0 | 1,290.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 3,000.0 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 28,520.3 | 16,775.2 | 1.70× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,990.0 | 1,170.0 | 1.70× faster |
| Output reuse: argmin | 512 × 3, float64 | 3,940.1 | 2,310.0 | 1.71× faster |
| fmin | 3 elements | 419.5 | 245.5 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 3,100.0 | 1.71× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,620.0 | 1,530.0 | 1.71× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,600.5 | 5,600.0 | 1.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 2,500.5 | 1.72× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 900.0 | 1.72× faster |
| array | 3 elements | 332.4 | 192.8 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 2,900.0 | 1.72× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,425.1 | 2,560.1 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 3,000.0 | 1.73× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 28,990.3 | 16,675.2 | 1.74× faster |
| imag | 3 elements | 266.0 | 153.0 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 3,100.0 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,000.0 | 10,900.0 | 1.74× faster |
| size | 1,024 elements | 219.0 | 125.5 | 1.75× faster |
| nonzero | 1,024 elements | 2,999.5 | 1,718.5 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,400.5 | 11,100.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| Output reuse: logical not | 8 × 3, float64 | 420.0 | 240.0 | 1.75× faster |
| Arguments: bincount weights | 8 elements | 510.0 | 290.1 | 1.76× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 2,500.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,400.0 | 2,500.0 | 1.76× faster |
| var | 1,024 elements | 11,608.6 | 6,583.6 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,300.0 | 13,200.5 | 1.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,900.5 | 5,600.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 3,900.0 | 1.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,550.5 | 11,000.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,800.0 | 2,700.0 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,800.0 | 2,700.0 | 1.78× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 29,945.4 | 16,825.2 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 5,372.3 | 3,016.3 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,000.0 | 2,800.0 | 1.79× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,400.0 | 13,100.0 | 1.79× faster |
| fabs | 3 elements | 357.5 | 200.0 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,000.0 | 10,600.0 | 1.79× faster |
| squared distance | 1,024 elements | 1,791.4 | 998.2 | 1.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,950.0 | 2,200.0 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,850.0 | 2,700.0 | 1.80× faster |
| arcsinh | 3 elements | 390.5 | 217.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,200.0 | 4,000.0 | 1.80× faster |
| ndim | 1,024 elements | 178.5 | 99.0 | 1.80× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,500.0 | 3,600.0 | 1.81× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,500.0 | 3,600.0 | 1.81× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,350.5 | 2,400.0 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,900.0 | 12,600.0 | 1.82× faster |
| rint | 3 elements | 354.5 | 195.0 | 1.82× faster |
| arctan2 | 3 elements | 396.1 | 217.8 | 1.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,800.0 | 7,000.0 | 1.83× faster |
| ndim | 3 elements | 179.5 | 98.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| rad2deg | 3 elements | 327.7 | 178.7 | 1.83× faster |
| logical xor | 3 elements | 365.9 | 199.4 | 1.84× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,910.0 | 1,040.0 | 1.84× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 460.0 | 250.0 | 1.84× faster |
| flip | 3 elements | 443.5 | 241.0 | 1.84× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,160.0 | 630.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 3,800.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,900.0 | 3,200.0 | 1.84× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 3,200.0 | 1.84× faster |
| flip | 1,024 elements | 443.0 | 240.0 | 1.85× faster |
| fromiter | 3 elements | 582.5 | 315.5 | 1.85× faster |
| multiply | 3 elements | 364.3 | 196.9 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 3,400.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,800.5 | 12,300.0 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 2,750.0 | 1.85× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| size | 3 elements | 216.5 | 116.5 | 1.86× faster |
| degrees | 3 elements | 331.4 | 178.3 | 1.86× faster |
| Array protocol: unpickle | 3 int64 elements | 3,173.6 | 1,707.2 | 1.86× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,300.1 | 1,775.1 | 1.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 2,200.0 | 1.86× faster |
| add | 3 elements | 366.5 | 196.4 | 1.87× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,120.0 | 600.0 | 1.87× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| subtract | 3 elements | 366.8 | 195.6 | 1.88× faster |
| array equiv | 1,024 elements | 2,075.5 | 1,104.5 | 1.88× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 470.0 | 250.0 | 1.88× faster |
| signbit | 3 elements | 358.0 | 190.0 | 1.88× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 980.0 | 520.0 | 1.88× faster |
| deg2rad | 3 elements | 329.4 | 174.3 | 1.89× faster |
| where(condition): 2d | 8 × 2 | 700.0 | 370.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.5 | 3,700.0 | 1.89× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,300.0 | 2,800.0 | 1.89× faster |
| array equal | 1,024 elements | 1,889.0 | 997.0 | 1.89× faster |
| var | 3 elements | 9,682.6 | 5,110.1 | 1.89× faster |
| squeeze | 1 × 16 × 64 | 292.0 | 154.0 | 1.90× faster |
| log1p | 3 elements | 373.0 | 196.5 | 1.90× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,300.5 | 12,800.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,700.0 | 3,000.0 | 1.90× faster |
| arctan | 3 elements | 368.0 | 193.5 | 1.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 3,200.0 | 1.91× faster |
| Array method: min | 1,024 elements | 780.3 | 408.8 | 1.91× faster |
| arcsin | 3 elements | 366.5 | 192.0 | 1.91× faster |
| fmax | 3 elements | 471.5 | 247.0 | 1.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,550.5 | 12,850.0 | 1.91× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 2,300.0 | 1.91× faster |
| Array method: astype | 3 elements | 313.8 | 164.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,750.0 | 3,000.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,600.0 | 2,400.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,600.0 | 2,400.0 | 1.92× faster |
| diagonal | 1 × 3 | 623.0 | 324.5 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,800.0 | 2,500.0 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| where(condition): 1d | 512 elements | 1,520.0 | 790.0 | 1.92× faster |
| exp | 3 elements | 369.5 | 192.0 | 1.92× faster |
| isscalar | 1,024 elements | 532.5 | 276.5 | 1.93× faster |
| logical or | 3 elements | 371.5 | 192.5 | 1.93× faster |
| conjugate | 3 elements | 359.0 | 186.0 | 1.93× faster |
| isscalar | 3 elements | 532.0 | 275.5 | 1.93× faster |
| expm1 | 3 elements | 367.5 | 190.0 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,650.0 | 1.94× faster |
| diagonal | 32 × 32 | 628.5 | 324.0 | 1.94× faster |
| divide | 3 elements | 351.1 | 180.9 | 1.94× faster |
| Output reuse: rint | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: floor | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,250.0 | 3,200.0 | 1.95× faster |
| true divide | 3 elements | 352.4 | 180.3 | 1.95× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 2,550.5 | 1.96× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| radians | 3 elements | 340.3 | 172.9 | 1.97× faster |
| Output reuse: add | 8 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| operator.xor | 3 elements | 487.1 | 247.1 | 1.97× faster |
| arange | 3 elements | 361.2 | 182.9 | 1.97× faster |
| nanmax | 1,024 elements, finite/NaN | 3,428.0 | 1,735.5 | 1.98× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,350.0 | 2,200.0 | 1.98× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,950.5 | 2,500.0 | 1.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,500.5 | 12,350.5 | 1.98× faster |
| Array method: all | 1,024 elements | 1,357.9 | 680.6 | 2.00× faster |
| log2 | 1,024 elements | 5,698.6 | 2,853.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 400.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 2,550.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 750.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 7,900.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,800.0 | 2,400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.5 | 2,500.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.5 | 2,000.0 | 2.00× faster |
| sinh | 3 elements | 420.5 | 210.0 | 2.00× faster |
| Arguments: sort descending | 512 × 3, float64 | 10,810.2 | 5,395.1 | 2.00× faster |
| iscomplexobj | 1,024 elements | 212.5 | 106.0 | 2.00× faster |
| flatnonzero | 1,024 elements | 3,631.5 | 1,811.0 | 2.01× faster |
| log10 | 3 elements | 399.0 | 198.5 | 2.01× faster |
| hypot | 3 elements | 374.1 | 186.1 | 2.01× faster |
| Array method: max | 1,024 elements | 837.4 | 416.5 | 2.01× faster |
| column stack | 1,024 elements | 2,981.5 | 1,477.0 | 2.02× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,250.5 | 2,600.0 | 2.02× faster |
| atleast 2d | 1,024 elements | 518.0 | 256.0 | 2.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,150.0 | 11,900.0 | 2.03× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,450.0 | 1,700.0 | 2.03× faster |
| Output reuse: divide | 8 × 3, float64 | 660.1 | 325.0 | 2.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,250.5 | 12,900.0 | 2.03× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,150.0 | 4,000.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 2,600.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.5 | 2,600.0 | 2.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,100.0 | 12,800.0 | 2.04× faster |
| log | 3 elements | 389.0 | 190.5 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,300.0 | 2.04× faster |
| sqrt | 3 elements | 320.0 | 156.2 | 2.05× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,000.0 | 3,900.0 | 2.05× faster |
| copy | 1,024 elements | 698.5 | 340.5 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.5 | 1,800.0 | 2.06× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| isposinf | 1,024 elements | 2,214.5 | 1,075.5 | 2.06× faster |
| log2 | 3 elements | 392.5 | 190.5 | 2.06× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: log2 | 512 × 3, float64 | 8,150.2 | 3,940.1 | 2.07× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 890.0 | 430.0 | 2.07× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,450.0 | 700.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 2,500.0 | 2.08× faster |
| prod | 1,024 elements | 2,395.5 | 1,149.0 | 2.08× faster |
| random.randint | 1,024 elements | 12,244.6 | 5,869.6 | 2.09× faster |
| tan | 3 elements | 335.8 | 160.9 | 2.09× faster |
| 3D vector component-wise multiplication | pre-existing rows | 387.7 | 185.7 | 2.09× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 710.0 | 340.0 | 2.09× faster |
| atleast 2d | 3 elements | 519.5 | 248.5 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,200.0 | 2.09× faster |
| cumprod | 1,024 elements | 5,647.3 | 2,698.7 | 2.09× faster |
| Output reuse: subtract | 8 × 3, float64 | 650.0 | 310.0 | 2.10× faster |
| Output reuse: multiply | 8 × 3, float64 | 650.0 | 310.0 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,200.0 | 2,000.0 | 2.10× faster |
| bincount | 3 elements | 406.5 | 193.5 | 2.10× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 715.0 | 340.0 | 2.10× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,900.0 | 2.11× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,900.0 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,900.0 | 2.11× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,010.3 | 5,700.2 | 2.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,950.0 | 12,300.5 | 2.11× faster |
| 2D vector component-wise multiplication | pre-existing rows | 387.6 | 183.6 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| isinf | 3 elements | 371.0 | 175.5 | 2.11× faster |
| Output reuse: concatenate | 8 × 3, float64 | 740.1 | 350.0 | 2.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 2,600.0 | 2.12× faster |
| clip | 1,024 elements | 2,521.5 | 1,191.4 | 2.12× faster |
| isfinite | 3 elements | 372.0 | 175.5 | 2.12× faster |
| Array protocol: pickle | 3 int64 elements | 4,933.8 | 2,324.0 | 2.12× faster |
| copy | 3 elements | 422.5 | 199.0 | 2.12× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 850.0 | 400.0 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| floor | 3 elements | 334.1 | 157.2 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,500.0 | 8,700.0 | 2.13× faster |
| 3D vector addition | pre-existing rows | 392.6 | 184.5 | 2.13× faster |
| 3D vector subtraction | pre-existing rows | 400.7 | 188.2 | 2.13× faster |
| 2D vector addition | pre-existing rows | 388.6 | 182.5 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,300.0 | 2.13× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,900.0 | 2,300.0 | 2.13× faster |
| arccos | 3 elements | 332.1 | 155.7 | 2.13× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 790.1 | 370.0 | 2.14× faster |
| cos | 3 elements | 337.4 | 158.0 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,450.0 | 2.14× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| linalg.det | 32 × 32 | 10,709.1 | 4,986.6 | 2.15× faster |
| nonzero | 3 elements | 551.0 | 256.0 | 2.15× faster |
| ceil | 3 elements | 334.6 | 155.4 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,900.0 | 3,200.0 | 2.16× faster |
| sin | 3 elements | 337.5 | 156.5 | 2.16× faster |
| log | 1,024 elements | 5,504.6 | 2,551.5 | 2.16× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,750.0 | 2,200.0 | 2.16× faster |
| 2D vector subtraction | pre-existing rows | 403.7 | 186.8 | 2.16× faster |
| integer divmod | 3 elements, int64 | 894.4 | 413.0 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| in-place bitwise and | 1,024 elements | 1,300.0 | 600.0 | 2.17× faster |
| in-place bitwise or | 1,024 elements | 1,300.0 | 600.0 | 2.17× faster |
| in-place bitwise xor | 1,024 elements | 1,300.0 | 600.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,750.5 | 8,650.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,900.5 | 11,900.0 | 2.18× faster |
| Arguments: interp period | 512 elements | 17,130.3 | 7,870.2 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,851.0 | 9,100.0 | 2.18× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,390.1 | 2,470.1 | 2.18× faster |
| divmod | 3 elements | 897.5 | 411.1 | 2.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 2,700.0 | 2.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| integer floor divide | 3 elements, int64 | 394.0 | 180.0 | 2.19× faster |
| nanmin | 1,024 elements, finite/NaN | 3,415.5 | 1,560.0 | 2.19× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 2,100.0 | 2.19× faster |
| determinant | 32 × 32 | 10,765.1 | 4,909.1 | 2.19× faster |
| integer remainder | 3 elements, int64 | 384.2 | 175.1 | 2.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,050.0 | 2,300.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| sin out | 8 elements | 440.0 | 200.0 | 2.20× faster |
| isnan | 3 elements | 387.0 | 175.5 | 2.21× faster |
| expm1 | 1,024 elements | 5,734.6 | 2,600.5 | 2.21× faster |
| minimum | 3 elements | 375.2 | 170.1 | 2.21× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 750.0 | 340.0 | 2.21× faster |
| integer mod | 3 elements, int64 | 407.1 | 184.4 | 2.21× faster |
| bitwise invert | 3 elements | 324.1 | 146.7 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.5 | 1,900.0 | 2.21× faster |
| operator.divmod | 3 elements | 1,009.8 | 456.5 | 2.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| integer positive | 3 elements, int64 | 322.3 | 145.5 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,100.0 | 2,300.0 | 2.22× faster |
| Output reuse: log | 512 × 3, float64 | 7,730.2 | 3,480.1 | 2.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| Output reuse: sqrt | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.5 | 900.0 | 2.22× faster |
| integer power | 3 elements, int64 | 361.3 | 162.5 | 2.22× faster |
| bitwise or | 3 elements | 359.2 | 161.5 | 2.22× faster |
| integer greater | 3 elements, int64 | 361.4 | 162.4 | 2.23× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,850.0 | 9,350.0 | 2.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,800.0 | 2,600.0 | 2.23× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,300.0 | 2.23× faster |
| integer greater equal | 3 elements, int64 | 361.8 | 162.1 | 2.23× faster |
| integer less equal | 3 elements, int64 | 361.7 | 162.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,350.0 | 1,500.0 | 2.23× faster |
| log1p | 1,024 elements | 7,217.1 | 3,229.5 | 2.23× faster |
| integer pow | 3 elements, int64 | 363.0 | 162.3 | 2.24× faster |
| bitwise not | 3 elements | 326.8 | 146.1 | 2.24× faster |
| integer equal | 3 elements, int64 | 361.4 | 161.5 | 2.24× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,510.1 | 2,460.1 | 2.24× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,655.6 | 12,790.2 | 2.24× faster |
| less equal | 3 elements | 372.7 | 165.8 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 400.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| in-place mod | 3 elements | 900.0 | 400.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,950.5 | 2,200.0 | 2.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,150.5 | 1,400.0 | 2.25× faster |
| bitwise and | 3 elements | 357.6 | 158.7 | 2.25× faster |
| equal | 3 elements | 374.5 | 166.2 | 2.25× faster |
| array split | 1,024 elements | 6,680.6 | 2,961.0 | 2.26× faster |
| bitwise xor | 3 elements | 361.5 | 160.1 | 2.26× faster |
| real | 3 elements | 182.0 | 80.5 | 2.26× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| iscomplexobj | 3 elements | 236.5 | 104.5 | 2.26× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.5 | 1,900.0 | 2.26× faster |
| fmin.different | 3 elements | 445.0 | 196.5 | 2.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| right shift | 3 elements | 364.5 | 160.8 | 2.27× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,470.0 | 1,970.0 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 2,200.0 | 2.27× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,100.0 | 2.27× faster |
| Output reuse: isfinite | 8 × 3, float64 | 410.0 | 180.1 | 2.28× faster |
| positive | 3 elements | 330.6 | 145.2 | 2.28× faster |
| integer negative | 3 elements, int64 | 333.9 | 146.6 | 2.28× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 570.0 | 250.0 | 2.28× faster |
| real | 1,024 elements | 181.5 | 79.5 | 2.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 2,800.0 | 2.29× faster |
| Output reuse: signbit | 8 × 3, float64 | 400.0 | 175.0 | 2.29× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,820.2 | 4,730.1 | 2.29× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,100.0 | 6,600.0 | 2.29× faster |
| not equal | 3 elements | 375.7 | 164.2 | 2.29× faster |
| left shift | 3 elements | 365.7 | 159.6 | 2.29× faster |
| integer less | 3 elements, int64 | 369.3 | 161.0 | 2.29× faster |
| sqrt out | 8 elements | 390.0 | 170.0 | 2.29× faster |
| full | 1,024 elements | 1,045.0 | 455.0 | 2.30× faster |
| greater | 3 elements | 380.4 | 165.5 | 2.30× faster |
| unravel index | 3 elements | 817.5 | 355.5 | 2.30× faster |
| 3D vector component-wise division | pre-existing rows | 383.6 | 166.8 | 2.30× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,400.0 | 9,300.0 | 2.30× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,000.0 | 6,950.0 | 2.30× faster |
| full like | 1,024 elements | 1,227.5 | 532.5 | 2.31× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,330.0 | 1,010.0 | 2.31× faster |
| Output reuse: round | 8 × 3, float64 | 970.0 | 420.0 | 2.31× faster |
| less | 3 elements | 381.4 | 165.1 | 2.31× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,680.0 | 1,160.0 | 2.31× faster |
| greater equal | 3 elements | 381.3 | 164.8 | 2.31× faster |
| split | 1,024 elements | 7,008.6 | 3,026.5 | 2.32× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,200.0 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,200.0 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.0 | 2,200.0 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,200.0 | 2.32× faster |
| Output reuse: take | 512 × 3, float64 | 3,570.1 | 1,540.0 | 2.32× faster |
| logical not | 3 elements | 333.4 | 143.8 | 2.32× faster |
| logical and | 3 elements | 379.1 | 163.1 | 2.32× faster |
| maximum | 3 elements | 378.0 | 162.6 | 2.32× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,100.5 | 22,401.0 | 2.33× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,680.1 | 1,150.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| in-place right shift | 1,024 elements | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 53,501.0 | 22,900.0 | 2.34× faster |
| integer add | 3 elements, int64 | 361.4 | 154.3 | 2.34× faster |
| invert | 3 elements | 363.3 | 154.8 | 2.35× faster |
| integer multiply | 3 elements, int64 | 361.8 | 154.1 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| sign | 3 elements | 338.1 | 143.3 | 2.36× faster |
| argmax | 1,024 elements | 1,246.5 | 528.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,200.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 2,200.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 2,200.0 | 2.36× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 550.0 | 2.36× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,805.0 | 1,185.1 | 2.37× faster |
| integer absolute | 3 elements, int64 | 329.4 | 139.1 | 2.37× faster |
| 2D vector component-wise division | pre-existing rows | 384.1 | 162.0 | 2.37× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,550.5 | 7,800.0 | 2.38× faster |
| operator.floordiv | 3 elements | 425.6 | 178.2 | 2.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,300.0 | 1,800.0 | 2.39× faster |
| integer positive | 1,024 elements, int64 | 573.1 | 239.7 | 2.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,500.0 | 2,300.0 | 2.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 6,900.0 | 2.39× faster |
| integer not equal | 3 elements, int64 | 391.7 | 163.5 | 2.40× faster |
| Arguments: index range | 512 × 3, float64 | 27,965.6 | 11,660.2 | 2.40× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| integer subtract | 3 elements, int64 | 368.8 | 153.0 | 2.41× faster |
| Output reuse: abs | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: negative | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: right shift | 8 × 3, int64 | 700.1 | 290.0 | 2.41× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| arcsinh | 1,024 elements | 18,931.2 | 7,816.1 | 2.42× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 2,800.0 | 2.43× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,352.3 | 555.9 | 2.43× faster |
| integer abs | 3 elements, int64 | 337.3 | 138.6 | 2.43× faster |
| integer maximum | 3 elements, int64 | 364.7 | 149.5 | 2.44× faster |
| integer operator.remainder | 3 elements, int64 | 404.1 | 165.6 | 2.44× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,465.0 | 600.1 | 2.44× faster |
| integer minimum | 3 elements, int64 | 365.1 | 149.4 | 2.44× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,565.1 | 640.0 | 2.45× faster |
| integer operator.power | 3 elements, int64 | 376.6 | 153.8 | 2.45× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,500.0 | 610.0 | 2.46× faster |
| integer operator.positive | 3 elements, int64 | 339.9 | 138.1 | 2.46× faster |
| result type | 3 elements | 186.4 | 75.4 | 2.47× faster |
| 2D vector unary plus | pre-existing rows | 346.6 | 139.9 | 2.48× faster |
| integer operator.negative | 3 elements, int64 | 360.6 | 145.5 | 2.48× faster |
| integer operator.not equal | 3 elements, int64 | 380.7 | 153.4 | 2.48× faster |
| arcsin | 1,024 elements | 6,463.1 | 2,602.5 | 2.48× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,650.0 | 2.48× faster |
| rad2deg | 1,024 elements | 1,729.4 | 695.4 | 2.49× faster |
| result type | 1,024 elements | 188.0 | 75.4 | 2.49× faster |
| 3D vector absolute value | pre-existing rows | 337.6 | 135.3 | 2.50× faster |
| integer operator.invert | 3 elements, int64 | 343.7 | 137.7 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 500.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| in-place floor divide | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 350.0 | 140.0 | 2.50× faster |
| Output reuse: positive | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: conjugate | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| integer operator.equal | 3 elements, int64 | 384.9 | 153.5 | 2.51× faster |
| 3D vector unary plus | pre-existing rows | 347.7 | 138.6 | 2.51× faster |
| negative | 3 elements | 341.2 | 135.3 | 2.52× faster |
| frombuffer.offset | 1,024 elements | 472.0 | 187.0 | 2.52× faster |
| degrees | 1,024 elements | 1,758.4 | 695.6 | 2.53× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,301.0 | 1,700.0 | 2.53× faster |
| absolute | 3 elements | 336.5 | 133.0 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,100.0 | 2,800.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,100.0 | 2,800.0 | 2.54× faster |
| Output reuse: left shift | 8 × 3, int64 | 710.0 | 280.0 | 2.54× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,430.0 | 1,350.0 | 2.54× faster |
| abs | 3 elements | 336.6 | 132.3 | 2.54× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,245.1 | 1,275.0 | 2.55× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 550.0 | 2.55× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 550.0 | 2.55× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 550.0 | 2.55× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 550.0 | 2.55× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 550.0 | 2.55× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 550.0 | 2.55× faster |
| 2D vector absolute value | pre-existing rows | 340.6 | 133.7 | 2.55× faster |
| random.rand | 3 elements | 605.5 | 237.5 | 2.55× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,530.1 | 600.0 | 2.55× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,750.1 | 3,430.1 | 2.55× faster |
| ones | 1,024 elements | 1,147.5 | 448.4 | 2.56× faster |
| Output reuse: arctan | 512 × 3, float64 | 9,165.2 | 3,580.1 | 2.56× faster |
| where | 1,024 elements | 2,062.3 | 805.1 | 2.56× faster |
| vstack | 1,024 elements | 2,669.5 | 1,042.0 | 2.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,600.0 | 2.56× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,410.0 | 550.0 | 2.56× faster |
| integer operator.bitwise and | 3 elements, int64 | 388.9 | 151.6 | 2.57× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,000.0 | 7,000.0 | 2.57× faster |
| around.decimals | 3 elements | 2,244.0 | 872.5 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,550.0 | 600.0 | 2.58× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,700.0 | 2.59× faster |
| shape | 3 elements | 204.5 | 79.0 | 2.59× faster |
| integer operator.bitwise or | 3 elements, int64 | 396.7 | 153.1 | 2.59× faster |
| argmin | 1,024 elements | 1,579.0 | 609.0 | 2.59× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.5 | 1,500.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,150.0 | 2.60× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 165.0 | 2.61× faster |
| arctan | 1,024 elements | 6,628.6 | 2,542.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.5 | 1,300.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 2,100.0 | 2.62× faster |
| diff | 1,024 elements | 2,995.5 | 1,143.0 | 2.62× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 385.5 | 147.0 | 2.62× faster |
| shape | 1,024 elements | 208.5 | 79.5 | 2.62× faster |
| integer operator.add | 3 elements, int64 | 381.2 | 145.3 | 2.62× faster |
| diag | 32 elements | 1,384.0 | 527.5 | 2.62× faster |
| integer operator.less equal | 3 elements, int64 | 403.0 | 153.6 | 2.62× faster |
| integer operator.absolute | 3 elements, int64 | 344.1 | 131.0 | 2.63× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,000.0 | 10,650.5 | 2.63× faster |
| distance | 1,024 elements | 2,539.5 | 963.6 | 2.64× faster |
| Output reuse: hypot | 8 × 3, float64 | 820.0 | 310.0 | 2.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| transpose | 16 × 64 | 384.0 | 145.0 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 2,000.0 | 2.65× faster |
| conjugate | 1,024 elements | 874.0 | 329.5 | 2.65× faster |
| integer operator.multiply | 3 elements, int64 | 383.3 | 144.5 | 2.65× faster |
| frombuffer.offset | 3 elements | 475.5 | 179.0 | 2.66× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 29,970.6 | 11,280.2 | 2.66× faster |
| split | 3 elements | 6,093.6 | 2,293.0 | 2.66× faster |
| matmul | 1,024 elements | 879.7 | 330.8 | 2.66× faster |
| array split | 3 elements | 5,648.1 | 2,123.5 | 2.66× faster |
| integer operator.positive | 1,024 elements, int64 | 620.2 | 233.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,200.5 | 4,950.0 | 2.67× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,240.1 | 840.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,550.0 | 1,700.0 | 2.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,550.5 | 1,700.0 | 2.68× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,550.5 | 1,700.0 | 2.68× faster |
| iscomplex | 3 elements | 563.5 | 210.5 | 2.68× faster |
| integer operator.less | 3 elements, int64 | 411.4 | 153.6 | 2.68× faster |
| round.decimals | 3 elements | 2,378.0 | 887.0 | 2.68× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.5 | 1,900.0 | 2.68× faster |
| Output reuse: vecdot | 8 × 3, float64 | 940.0 | 350.0 | 2.69× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| transpose | 1 × 3 | 390.0 | 144.5 | 2.70× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,350.0 | 500.0 | 2.70× faster |
| integer operator.greater equal | 3 elements, int64 | 408.4 | 151.1 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 1,200.5 | 2.71× faster |
| integer operator.greater | 3 elements, int64 | 409.1 | 151.1 | 2.71× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,500.0 | 7,200.0 | 2.71× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,440.1 | 900.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| unique: return counts | 512 elements | 13,875.1 | 5,100.1 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 550.0 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,500.0 | 2.73× faster |
| arccos | 1,024 elements | 6,751.4 | 2,462.6 | 2.74× faster |
| integer operator.subtract | 3 elements, int64 | 403.0 | 146.7 | 2.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,850.5 | 2.76× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 717.0 | 259.6 | 2.76× faster |
| 3D vector negation | pre-existing rows | 354.1 | 128.2 | 2.76× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,600.2 | 3,470.1 | 2.77× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 20,201.0 | 7,300.0 | 2.77× faster |
| operator.right shift | 3 elements | 472.4 | 170.3 | 2.77× faster |
| sort | 3 elements, non-monotonic | 834.0 | 300.0 | 2.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.5 | 2.78× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,650.0 | 2.79× faster |
| 2D vector negation | pre-existing rows | 357.8 | 128.3 | 2.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| where(condition): 2d | 512 × 2 | 5,740.1 | 2,050.0 | 2.80× faster |
| column stack | 3 elements | 1,708.0 | 608.0 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 19,200.0 | 6,800.0 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,800.0 | 2.83× faster |
| integer true divide | 3 elements, int64 | 844.8 | 298.1 | 2.83× faster |
| iscomplex | 1,024 elements | 673.0 | 236.5 | 2.85× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,890.2 | 3,475.1 | 2.85× faster |
| dot | 1,024 elements | 676.7 | 237.4 | 2.85× faster |
| operator.left shift | 3 elements | 580.9 | 203.5 | 2.85× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 2,300.0 | 2.87× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,020.0 | 355.0 | 2.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,750.5 | 2,000.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,250.0 | 2.88× faster |
| exp | 1,024 elements | 5,920.1 | 2,045.5 | 2.89× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,900.5 | 2.90× faster |
| integer divide | 3 elements, int64 | 898.2 | 309.9 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 2,000.0 | 2.90× faster |
| reshape | 1,024 elements | 657.5 | 226.5 | 2.90× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,500.0 | 10,500.5 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,300.0 | 2.91× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,700.0 | 4,700.0 | 2.91× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 321.0 | 110.0 | 2.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,400.0 | 2.93× faster |
| searchsorted | 1,024 elements | 14,115.2 | 4,781.6 | 2.95× faster |
| cos | 1,024 elements | 6,829.1 | 2,313.1 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 2,200.5 | 2.95× faster |
| vstack | 3 elements | 1,909.0 | 644.5 | 2.96× faster |
| eye | 32 × 32 | 1,512.5 | 509.0 | 2.97× faster |
| sin | 1,024 elements | 6,481.8 | 2,179.2 | 2.97× faster |
| interp.unordered | 3 elements | 945.0 | 317.0 | 2.98× faster |
| bool | scalar 1,024 | 241.5 | 81.0 | 2.98× faster |
| ones like | 1,024 elements | 1,451.0 | 484.0 | 3.00× faster |
| eye | 2 × 2 | 1,031.5 | 344.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.5 | 500.0 | 3.00× faster |
| log10 | 1,024 elements | 8,755.6 | 2,909.0 | 3.01× faster |
| fliplr | 1,024 elements | 367.5 | 122.0 | 3.01× faster |
| diag | 3 elements | 1,071.5 | 355.0 | 3.02× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,940.0 | 640.0 | 3.03× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,640.0 | 1,200.0 | 3.03× faster |
| Output reuse: maximum | 8 × 3, float64 | 670.0 | 220.0 | 3.05× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,500.5 | 9,000.0 | 3.06× faster |
| Output reuse: cos | 512 × 3, float64 | 9,230.2 | 3,020.1 | 3.06× faster |
| stack | 1,024 elements | 2,710.2 | 886.7 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,600.0 | 3.06× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,760.3 | 4,485.1 | 3.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 570.0 | 185.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 2,300.0 | 3.09× faster |
| flatnonzero | 3 elements | 1,043.0 | 337.5 | 3.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 5,200.0 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,550.0 | 500.0 | 3.10× faster |
| integer operator.true divide | 3 elements, int64 | 879.4 | 282.2 | 3.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,800.0 | 2,500.5 | 3.12× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,800.0 | 2,500.0 | 3.12× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,250.0 | 400.0 | 3.12× faster |
| radians | 1,024 elements | 1,742.1 | 557.4 | 3.13× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 16,600.0 | 5,300.0 | 3.13× faster |
| deg2rad | 1,024 elements | 1,744.8 | 556.6 | 3.13× faster |
| array equiv | 3 elements | 1,581.5 | 504.5 | 3.13× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,205.0 | 1,020.0 | 3.14× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,300.0 | 3.15× faster |
| Output reuse: log10 | 512 × 3, float64 | 12,650.2 | 4,010.1 | 3.15× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,950.5 | 2,200.0 | 3.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,900.0 | 2,500.0 | 3.16× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,265.0 | 400.0 | 3.16× faster |
| Output reuse: exp | 512 × 3, float64 | 8,255.2 | 2,610.0 | 3.16× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| Arguments: searchsorted right | 512 elements | 920.1 | 290.0 | 3.17× faster |
| array equal | 3 elements | 1,317.0 | 415.0 | 3.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,700.0 | 3.18× faster |
| operator.matmul | 1,024 elements | 888.5 | 279.0 | 3.18× faster |
| Output reuse: minimum | 8 × 3, float64 | 670.0 | 210.0 | 3.19× faster |
| squared length | 1,024 elements | 739.7 | 231.4 | 3.20× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| Output reuse: fmax | 8 × 3, float64 | 640.0 | 200.0 | 3.20× faster |
| Arguments: unique equal nan | 512 elements | 12,125.3 | 3,785.1 | 3.20× faster |
| Output reuse: radians | 512 × 3, float64 | 2,440.0 | 760.0 | 3.21× faster |
| Array protocol: repr | 1,024 int64 elements | 34,973.4 | 10,843.1 | 3.23× faster |
| interp | 3 elements | 978.0 | 303.0 | 3.23× faster |
| all | 1,024 elements | 2,139.9 | 662.8 | 3.23× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,390.1 | 740.0 | 3.23× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,700.0 | 3.24× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,010.0 | 620.0 | 3.24× faster |
| cumsum | 1,024 elements | 3,999.0 | 1,233.0 | 3.24× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,900.5 | 8,900.0 | 3.25× faster |
| Arguments: unique options | 512 elements | 33,525.7 | 10,320.2 | 3.25× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,200.0 | 5,600.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| in-place left shift | 1,024 elements | 1,300.0 | 400.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,250.0 | 1,300.0 | 3.27× faster |
| reshape | 3 elements | 680.0 | 208.0 | 3.27× faster |
| Array method: prod | 3 elements | 648.5 | 198.0 | 3.28× faster |
| bool | scalar 3 | 265.0 | 80.5 | 3.29× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 25,200.0 | 7,650.5 | 3.29× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,650.0 | 500.0 | 3.30× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,030.1 | 1,820.0 | 3.31× faster |
| positive | 1,024 elements | 802.8 | 242.3 | 3.31× faster |
| count nonzero | 3 elements | 311.0 | 93.5 | 3.33× faster |
| inner | 1,024 elements | 924.0 | 277.5 | 3.33× faster |
| variable-count repeat | 8 elements, int64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,650.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 450.0 | 3.33× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,400.0 | 4,900.0 | 3.35× faster |
| Output reuse: fmin | 8 × 3, float64 | 670.0 | 200.0 | 3.35× faster |
| Output reuse: positive | 512 × 3, float64 | 1,040.0 | 310.0 | 3.35× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,980.0 | 590.0 | 3.36× faster |
| hstack | 1,024 elements | 1,928.6 | 574.4 | 3.36× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 655.0 | 195.0 | 3.36× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,920.0 | 570.0 | 3.37× faster |
| Output reuse: copysign | 8 × 3, float64 | 640.0 | 190.0 | 3.37× faster |
| Array method: any | 3 elements | 1,100.0 | 326.0 | 3.37× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 22,100.0 | 6,500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| unique: return index, return counts, return inverse | 512 elements | 35,060.4 | 10,300.2 | 3.40× faster |
| variable-count repeat | 512 elements, int64, contiguous | 19,800.0 | 5,800.0 | 3.41× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 24,300.0 | 7,100.0 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,350.0 | 3,900.0 | 3.42× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 29,450.5 | 8,600.0 | 3.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,350.5 | 3,600.0 | 3.43× faster |
| ravel multi index | 3 elements | 987.5 | 287.5 | 3.43× faster |
| sin out | 512 elements | 3,750.0 | 1,090.0 | 3.44× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,340.0 | 680.0 | 3.44× faster |
| Output reuse: argmax | 8 × 3, float64 | 895.0 | 260.0 | 3.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 1,450.0 | 3.45× faster |
| ptp | 1,024 elements | 2,714.5 | 787.0 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,800.0 | 4,000.0 | 3.45× faster |
| Output reuse: conjugate | 512 × 3, float64 | 1,070.0 | 310.0 | 3.45× faster |
| Output reuse: greater equal | 8 × 3, float64 | 640.0 | 185.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 1,500.0 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,500.0 | 3,600.5 | 3.47× faster |
| Output reuse: not equal | 8 × 3, float64 | 660.1 | 190.0 | 3.47× faster |
| Output reuse: clip | 8 × 3, float64 | 2,085.0 | 600.0 | 3.48× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,330.1 | 670.0 | 3.48× faster |
| indices | 32 × 32 | 3,489.5 | 1,002.5 | 3.48× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,950.0 | 560.0 | 3.48× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,945.4 | 8,580.1 | 3.49× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,701.0 | 3,350.5 | 3.49× faster |
| Array protocol: iter | 3 int64 elements | 521.8 | 149.2 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,650.0 | 3,900.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 665.0 | 190.0 | 3.50× faster |
| Output reuse: stack | 8 × 3, float64 | 2,380.0 | 680.0 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,950.5 | 3,700.0 | 3.50× faster |
| Output reuse: argmin | 8 × 3, float64 | 880.0 | 250.1 | 3.52× faster |
| Output reuse: less | 8 × 3, float64 | 635.1 | 180.0 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,000.0 | 1,700.0 | 3.53× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,130.0 | 320.0 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,200.0 | 3,450.5 | 3.54× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,300.0 | 650.0 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,750.5 | 3,600.0 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,800.0 | 3,600.0 | 3.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 450.0 | 3.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,800.5 | 3,600.0 | 3.56× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,240.0 | 910.0 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,900.0 | 3,900.0 | 3.56× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,350.5 | 1,500.0 | 3.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 700.0 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,800.0 | 3,300.0 | 3.58× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,700.2 | 3,795.1 | 3.61× faster |
| Output reuse: greater | 8 × 3, float64 | 670.0 | 185.0 | 3.62× faster |
| Array protocol: contains | 1,024 int64 elements | 2,005.3 | 552.1 | 3.63× faster |
| linspace: dtype=float64 | 512 samples | 6,230.0 | 1,715.0 | 3.63× faster |
| diff | 3 elements | 1,840.0 | 506.5 | 3.63× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,850.5 | 3,250.0 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,400.0 | 3,400.0 | 3.65× faster |
| Output reuse: sin | 512 × 3, float64 | 9,710.2 | 2,660.1 | 3.65× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,170.0 | 320.0 | 3.66× faster |
| Array method: max | 3 elements | 618.9 | 169.2 | 3.66× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,650.0 | 4,000.0 | 3.66× faster |
| Array method: sum | 1,024 elements | 828.6 | 226.0 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,100.0 | 3,300.0 | 3.67× faster |
| Arguments: index range | 8 × 3, float64 | 2,240.0 | 610.1 | 3.67× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,175.0 | 320.0 | 3.67× faster |
| fliplr | 3 elements | 424.0 | 115.0 | 3.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 1,300.0 | 3.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.5 | 1,300.0 | 3.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,950.5 | 3,500.0 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,450.0 | 3,900.0 | 3.71× faster |
| intp | scalar 1,024 | 289.0 | 78.0 | 3.71× faster |
| Array method: min | 3 elements | 579.3 | 156.3 | 3.71× faster |
| Arguments: searchsorted right | 8 elements | 890.0 | 240.0 | 3.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,000.0 | 3,500.0 | 3.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,600.0 | 700.0 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,600.5 | 700.0 | 3.71× faster |
| Output reuse: equal | 8 × 3, float64 | 670.0 | 180.0 | 3.72× faster |
| Output reuse: less equal | 8 × 3, float64 | 670.0 | 180.0 | 3.72× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,620.0 | 435.0 | 3.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| argwhere | 1,024 elements | 5,362.1 | 1,427.4 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,700.0 | 3,900.0 | 3.77× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| rollaxis | 1 × 3 | 646.5 | 170.5 | 3.79× faster |
| fabs | 1,024 elements | 2,429.0 | 640.5 | 3.79× faster |
| ix  | 1,024 elements | 1,983.7 | 522.2 | 3.80× faster |
| rollaxis | 16 × 64 | 645.5 | 169.5 | 3.81× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 24,000.0 | 6,300.0 | 3.81× faster |
| linspace | 1,024 elements | 5,916.9 | 1,552.5 | 3.81× faster |
| identity | 32 × 32 | 2,031.5 | 533.0 | 3.81× faster |
| trace | 32 × 32 | 1,102.0 | 288.5 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,350.5 | 1,400.0 | 3.82× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,770.1 | 1,770.0 | 3.82× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,650.1 | 430.0 | 3.84× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,600.5 | 3,800.0 | 3.84× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,000.0 | 1,300.0 | 3.85× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,850.0 | 3,600.0 | 3.85× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 899.2 | 233.7 | 3.85× faster |
| broadcast arrays | 1,024 elements | 1,300.0 | 337.5 | 3.85× faster |
| broadcast arrays | 3 elements | 1,303.0 | 338.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| take | 3 elements | 952.5 | 246.5 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,600.0 | 3,000.0 | 3.87× faster |
| full | 3 elements | 734.0 | 189.5 | 3.87× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 872.3 | 225.1 | 3.88× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 869.7 | 224.3 | 3.88× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 912.2 | 235.1 | 3.88× faster |
| where | 3 elements | 829.1 | 212.7 | 3.90× faster |
| full like | 3 elements | 901.5 | 231.0 | 3.90× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,050.0 | 3,600.0 | 3.90× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,210.0 | 565.1 | 3.91× faster |
| 2D vector addition | indexed row, tuple as left operand | 882.8 | 225.5 | 3.91× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,350.0 | 600.0 | 3.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,350.0 | 600.0 | 3.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,350.0 | 600.0 | 3.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,350.0 | 600.0 | 3.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,750.5 | 700.0 | 3.93× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,500.0 | 3.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 1,500.0 | 3.93× faster |
| variable-count repeat | 512 elements, float64, contiguous | 27,600.0 | 7,000.0 | 3.94× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 872.0 | 221.0 | 3.95× faster |
| intp | scalar 3 | 304.0 | 77.0 | 3.95× faster |
| int64 | scalar 3 | 304.5 | 77.0 | 3.95× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 904.5 | 228.7 | 3.95× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 23,400.5 | 5,900.0 | 3.97× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,905.1 | 480.0 | 3.97× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 879.6 | 221.3 | 3.97× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 888.9 | 223.4 | 3.98× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,900.1 | 980.0 | 3.98× faster |
| ix  | 3 elements | 1,932.4 | 485.4 | 3.98× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 906.5 | 226.9 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 550.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,400.0 | 600.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,400.0 | 600.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,400.5 | 600.0 | 4.00× faster |
| moveaxis | 1 × 3 | 2,412.5 | 601.0 | 4.01× faster |
| 3D vector addition | indexed row, tuple as left operand | 906.6 | 225.8 | 4.02× faster |
| 2D vector addition | indexed row, tuple as right operand | 877.5 | 218.3 | 4.02× faster |
| moveaxis | 16 × 64 | 2,420.5 | 602.0 | 4.02× faster |
| int64 | scalar 1,024 | 308.0 | 76.5 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,100.5 | 3,500.0 | 4.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 910.9 | 226.0 | 4.03× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,050.5 | 1,500.0 | 4.03× faster |
| cross | 1,024 × 3 | 25,501.8 | 6,290.1 | 4.05× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,135.0 | 770.1 | 4.07× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 893.0 | 219.2 | 4.07× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,450.0 | 600.0 | 4.08× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,450.0 | 600.0 | 4.08× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 911.1 | 223.1 | 4.08× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,985.2 | 2,440.1 | 4.09× faster |
| Output reuse: tan | 512 × 3, float64 | 11,910.2 | 2,910.1 | 4.09× faster |
| 3D vector addition | indexed row, tuple as right operand | 908.7 | 221.8 | 4.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,750.5 | 1,400.0 | 4.11× faster |
| repeat | 3 elements | 853.0 | 207.5 | 4.11× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,145.1 | 765.0 | 4.11× faster |
| linspace: dtype=bool | 512 samples | 7,085.1 | 1,720.0 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,450.0 | 3,500.0 | 4.13× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,400.0 | 3,000.0 | 4.13× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,900.0 | 700.0 | 4.14× faster |
| identity | 2 × 2 | 1,543.0 | 372.0 | 4.15× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 650.0 | 4.15× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,400.0 | 1,300.0 | 4.15× faster |
| stack | 3 elements | 1,980.8 | 475.5 | 4.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,500.5 | 600.0 | 4.17× faster |
| tan | 1,024 elements | 8,697.1 | 2,084.1 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 550.0 | 4.18× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 550.0 | 4.18× faster |
| zeros like: dtype=int | 512 elements | 1,310.0 | 310.0 | 4.23× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,100.1 | 970.1 | 4.23× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,950.0 | 930.0 | 4.25× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,200.1 | 750.0 | 4.27× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,200.5 | 5,900.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,000.0 | 700.0 | 4.29× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 41,200.5 | 9,600.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,050.0 | 1,400.0 | 4.32× faster |
| zeros like: dtype=float | 512 elements | 1,340.0 | 310.0 | 4.32× faster |
| amin | 1,024 elements | 1,554.3 | 359.3 | 4.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,850.0 | 1,350.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 550.0 | 4.36× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,390.2 | 2,150.1 | 4.37× faster |
| expand dims | 3 elements | 1,349.0 | 308.5 | 4.37× faster |
| nansum | 1,024 elements, finite/NaN | 7,715.6 | 1,756.5 | 4.39× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,650.5 | 600.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,650.5 | 600.0 | 4.42× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,085.2 | 2,280.1 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,990.0 | 900.0 | 4.43× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,580.2 | 2,150.1 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,800.5 | 1,300.0 | 4.46× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 35,700.0 | 8,000.0 | 4.46× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 704.6 | 157.3 | 4.48× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,600.5 | 1,250.0 | 4.48× faster |
| amax | 1,024 elements | 1,634.0 | 364.3 | 4.49× faster |
| trace | 1 × 3 | 1,181.5 | 263.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 200.0 | 4.50× faster |
| in-place bitwise or | 3 elements | 900.0 | 200.0 | 4.50× faster |
| in-place left shift | 3 elements | 900.0 | 200.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.5 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.5 | 600.0 | 4.50× faster |
| expand dims | 1,024 elements | 1,373.0 | 305.0 | 4.50× faster |
| linspace: dtype=int64 | 512 samples | 11,420.1 | 2,530.0 | 4.51× faster |
| broadcast to | 1,024 elements | 2,250.0 | 497.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,900.0 | 1,300.0 | 4.54× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 550.0 | 4.55× faster |
| 2D vector subtraction | existing row, tuple as left operand | 706.8 | 155.3 | 4.55× faster |
| 2D vector addition | existing row, tuple as left operand | 713.7 | 156.3 | 4.57× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 734.6 | 160.5 | 4.58× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 714.0 | 155.6 | 4.59× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,750.0 | 1,250.5 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,750.0 | 1,250.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,000.0 | 1,300.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,000.5 | 1,300.0 | 4.62× faster |
| 3D vector addition | existing row, tuple as left operand | 740.3 | 159.5 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,050.5 | 1,300.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| sinh | 1,024 elements | 12,282.7 | 2,618.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,300.0 | 4.69× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,100.0 | 1,300.0 | 4.69× faster |
| 3D vector subtraction | existing row, tuple as left operand | 739.7 | 157.5 | 4.70× faster |
| 2D vector addition | existing row, tuple as right operand | 702.3 | 149.5 | 4.70× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,650.5 | 1,200.0 | 4.71× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 740.3 | 156.9 | 4.72× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 715.4 | 151.6 | 4.72× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,900.0 | 1,250.0 | 4.72× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 550.0 | 4.73× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 550.0 | 4.73× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,700.0 | 1,200.0 | 4.75× faster |
| zeros like: dtype=bool | 512 elements | 1,140.0 | 240.0 | 4.75× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 747.6 | 157.1 | 4.76× faster |
| broadcast shapes | 1,024 elements | 1,296.5 | 271.5 | 4.78× faster |
| Array method: any | 1,024 elements | 1,526.0 | 319.5 | 4.78× faster |
| zeros like: dtype=bool | 8 elements | 1,100.0 | 230.0 | 4.78× faster |
| linspace: endpoint=False | 512 samples | 5,075.0 | 1,060.0 | 4.79× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 500.0 | 4.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,400.0 | 500.0 | 4.80× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,400.0 | 500.0 | 4.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,650.0 | 550.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 3D vector addition | existing row, tuple as right operand | 734.3 | 151.4 | 4.85× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,090.0 | 430.0 | 4.86× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,545.3 | 5,420.0 | 4.90× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 550.0 | 4.91× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 550.0 | 4.91× faster |
| Output reuse: sinh | 512 × 3, float64 | 18,155.3 | 3,690.0 | 4.92× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 739.8 | 149.5 | 4.95× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,050.0 | 4.95× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,795.2 | 1,775.1 | 4.95× faster |
| linspace: retstep=True | 512 samples | 5,725.0 | 1,155.1 | 4.96× faster |
| arctan2 | 1,024 elements | 15,998.2 | 3,218.8 | 4.97× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 70,465.8 | 14,165.2 | 4.97× faster |
| meshgrid | two 32-element vectors | 13,659.7 | 2,736.5 | 4.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| zeros like: dtype=int | 8 elements | 1,100.0 | 220.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 500.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| broadcast to | 3 elements | 2,205.5 | 440.5 | 5.01× faster |
| 2D vector subtraction | existing row, tuple as right operand | 759.8 | 151.4 | 5.02× faster |
| broadcast shapes | 3 elements | 1,323.0 | 263.5 | 5.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 36,300.0 | 7,200.0 | 5.04× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 71,195.8 | 14,115.2 | 5.04× faster |
| zeros like: dtype=float | 8 elements | 1,110.0 | 220.0 | 5.05× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,130.1 | 815.0 | 5.07× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,550.0 | 500.0 | 5.10× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,100.5 | 1,000.0 | 5.10× faster |
| outer | 3 elements | 1,804.0 | 351.5 | 5.13× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,160.1 | 420.0 | 5.14× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 784.9 | 151.7 | 5.17× faster |
| 3D vector subtraction | existing row, tuple as right operand | 791.1 | 152.4 | 5.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,170.0 | 610.1 | 5.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,200.5 | 1,000.0 | 5.20× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,595.1 | 1,450.0 | 5.24× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,250.0 | 1,000.0 | 5.25× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,940.0 | 560.0 | 5.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,675.1 | 700.0 | 5.25× faster |
| std | 1,024 elements | 12,576.2 | 2,390.5 | 5.26× faster |
| matmul | 3 elements | 783.6 | 148.9 | 5.26× faster |
| outer | 1,024 elements | 12,745.7 | 2,416.5 | 5.27× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,880.2 | 1,670.0 | 5.32× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,980.0 | 560.0 | 5.32× faster |
| Output reuse: std | 512 × 3, float64 | 30,555.6 | 5,740.1 | 5.32× faster |
| interp.unordered | 1,024 elements | 61,753.3 | 11,539.1 | 5.35× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,020.0 | 190.0 | 5.37× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,830.1 | 1,085.0 | 5.37× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,030.0 | 560.0 | 5.41× faster |
| argsort | 3 elements, non-monotonic | 1,147.5 | 211.0 | 5.44× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,830.0 | 520.0 | 5.44× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,740.1 | 1,050.0 | 5.47× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,735.1 | 500.0 | 5.47× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,900.0 | 530.0 | 5.47× faster |
| searchsorted | 3 elements | 883.5 | 161.0 | 5.49× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,145.6 | 5,490.1 | 5.49× faster |
| zeros like | 1,024 elements | 1,287.2 | 233.5 | 5.51× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,105.0 | 560.0 | 5.54× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,960.0 | 530.0 | 5.58× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 500.0 | 5.60× faster |
| Array method: mean | 1,024 elements | 2,519.5 | 445.0 | 5.66× faster |
| Arguments: interp period | 8 elements | 10,400.2 | 1,830.1 | 5.68× faster |
| Array method: sum | 3 elements | 579.4 | 101.9 | 5.69× faster |
| around | 3 elements | 988.5 | 173.5 | 5.70× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,875.1 | 680.0 | 5.70× faster |
| vecdot | 3 elements | 741.0 | 129.5 | 5.72× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,030.1 | 1,050.0 | 5.74× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 400.0 | 5.75× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,680.0 | 640.0 | 5.75× faster |
| Arguments: std correction | 512 × 3, float64 | 30,420.6 | 5,240.1 | 5.81× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,000.6 | 5,310.1 | 5.84× faster |
| array | 1,024 elements | 29,294.0 | 4,995.7 | 5.86× faster |
| integer operator.matmul | 3 elements, int64 | 779.2 | 132.1 | 5.90× faster |
| Output reuse: var | 512 × 3, float64 | 29,310.6 | 4,910.1 | 5.97× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 400.0 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,400.0 | 400.0 | 6.00× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,840.0 | 470.0 | 6.04× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,695.1 | 935.0 | 6.09× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,810.1 | 620.0 | 6.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,700.0 | 1,900.0 | 6.16× faster |
| Output reuse: all | 512 × 3, float64 | 8,495.1 | 1,370.0 | 6.20× faster |
| ravel multi index | 1,024 elements | 5,363.6 | 864.5 | 6.20× faster |
| ones like | 3 elements | 1,058.0 | 170.5 | 6.21× faster |
| ones | 3 elements | 820.0 | 132.1 | 6.21× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D vector cross product | pre-existing rows | 448.9 | 71.6 | 6.27× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,100.0 | 650.0 | 6.31× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,255.6 | 4,620.1 | 6.33× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,865.2 | 1,400.0 | 6.33× faster |
| argmin | 3 elements | 918.0 | 144.0 | 6.38× faster |
| meshgrid | two 3-element vectors | 12,334.6 | 1,930.0 | 6.39× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,725.6 | 4,620.1 | 6.43× faster |
| hstack | 3 elements | 1,335.3 | 206.9 | 6.45× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,420.1 | 220.0 | 6.45× faster |
| Array method: all | 3 elements | 1,069.9 | 164.7 | 6.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| Arguments: var correction | 512 × 3, float64 | 29,910.6 | 4,590.1 | 6.52× faster |
| round | 3 elements | 912.6 | 139.9 | 6.52× faster |
| operator.matmul | 3 elements | 731.5 | 111.5 | 6.56× faster |
| tile | 1,024 elements | 3,268.5 | 498.0 | 6.56× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 63,280.7 | 9,590.1 | 6.60× faster |
| Output reuse: sum | 512 × 3, float64 | 8,970.2 | 1,350.1 | 6.64× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,690.1 | 1,000.0 | 6.69× faster |
| interp.periodic | 3 elements | 10,399.1 | 1,552.5 | 6.70× faster |
| random.uniform | 3 elements | 1,750.0 | 259.5 | 6.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 64,455.7 | 9,465.1 | 6.81× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,100.0 | 600.0 | 6.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,100.0 | 600.0 | 6.83× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,400.1 | 350.0 | 6.86× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 63,065.7 | 9,180.1 | 6.87× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 400.0 | 6.88× faster |
| mean method: out | 512 × 4 × 3, float64 | 63,085.7 | 9,130.1 | 6.91× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,565.0 | 660.0 | 6.92× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,730.0 | 250.0 | 6.92× faster |
| zeros like | 3 elements | 974.1 | 140.7 | 6.92× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,250.1 | 180.0 | 6.94× faster |
| sum | 1,024 elements | 1,583.4 | 226.7 | 6.98× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 64,280.7 | 9,145.1 | 7.03× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,690.1 | 240.0 | 7.04× faster |
| inner | 3 elements | 767.5 | 108.0 | 7.11× faster |
| mean function: out | 512 × 4 × 3, float64 | 64,265.7 | 9,040.1 | 7.11× faster |
| isneginf | 3 elements | 1,225.5 | 172.0 | 7.12× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,080.0 | 290.0 | 7.17× faster |
| cumsum | 3 elements | 1,345.5 | 187.5 | 7.18× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,545.0 | 630.0 | 7.21× faster |
| argmax | 3 elements | 1,044.5 | 144.5 | 7.23× faster |
| Array method: mean | 3 elements | 2,064.0 | 285.0 | 7.24× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,490.8 | 5,170.1 | 7.25× faster |
| ptp | 3 elements | 2,156.0 | 297.0 | 7.26× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,300.0 | 450.0 | 7.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,400.0 | 2,100.0 | 7.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,430.1 | 590.0 | 7.51× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,650.1 | 615.0 | 7.56× faster |
| diagflat | 32 elements | 4,695.6 | 616.5 | 7.62× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,400.0 | 3,200.0 | 7.62× faster |
| indices | 2 × 2 | 2,610.0 | 341.0 | 7.65× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,580.2 | 1,355.1 | 7.81× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,030.0 | 260.0 | 7.81× faster |
| linspace: dtype=int64 | 8 samples | 6,290.1 | 795.0 | 7.91× faster |
| Output reuse: sum | 8 × 3, float64 | 1,900.1 | 240.0 | 7.92× faster |
| 3D vector dot product | pre-existing rows | 570.1 | 71.2 | 8.01× faster |
| Output reuse: all | 8 × 3, float64 | 1,940.0 | 240.1 | 8.08× faster |
| Output reuse: prod | 8 × 3, float64 | 1,860.0 | 230.0 | 8.09× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,190.1 | 640.0 | 8.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,500.0 | 1,900.0 | 8.16× faster |
| 2D vector dot product | pre-existing rows | 575.1 | 70.4 | 8.17× faster |
| dot | 3 elements | 569.7 | 68.5 | 8.32× faster |
| Output reuse: any | 8 × 3, float64 | 1,915.1 | 230.0 | 8.33× faster |
| unique: return index | 8 elements | 5,260.1 | 630.0 | 8.35× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,650.4 | 2,460.0 | 8.39× faster |
| Output reuse: amin | 8 × 3, float64 | 2,100.1 | 250.0 | 8.40× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,450.4 | 2,430.1 | 8.42× faster |
| isclose | 1,024 elements | 19,907.2 | 2,326.5 | 8.56× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,670.0 | 195.1 | 8.56× faster |
| Output reuse: amax | 8 × 3, float64 | 2,140.1 | 250.0 | 8.56× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,590.0 | 185.0 | 8.59× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,300.1 | 610.0 | 8.69× faster |
| unique: axis=0, return counts | 512 × 2 | 208,357.4 | 23,750.2 | 8.77× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,180.0 | 590.0 | 8.78× faster |
| Output reuse: amax | 512 × 3, float64 | 19,255.3 | 2,180.1 | 8.83× faster |
| cumprod | 3 elements | 1,448.5 | 164.0 | 8.83× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,770.0 | 200.0 | 8.85× faster |
| clip | 3 elements | 1,991.7 | 223.8 | 8.90× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,500.3 | 1,500.0 | 9.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,005.0 | 550.0 | 9.10× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,650.0 | 180.0 | 9.17× faster |
| coplanar | 1,024 points | 1,306,272.6 | 141,570.2 | 9.23× faster |
| prod | 3 elements | 1,379.5 | 147.5 | 9.35× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,000.0 | 1,600.0 | 9.38× faster |
| Output reuse: amin | 512 × 3, float64 | 19,270.4 | 2,035.0 | 9.47× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,610.0 | 170.0 | 9.47× faster |
| any | 3 elements | 1,902.5 | 200.5 | 9.49× faster |
| linspace: dtype=float64 | 8 samples | 5,235.1 | 550.0 | 9.52× faster |
| mean | 1,024 elements | 2,861.0 | 299.5 | 9.55× faster |
| unique: axis=0, return index | 512 × 2 | 215,987.4 | 22,585.2 | 9.56× faster |
| isposinf | 3 elements | 1,657.5 | 171.5 | 9.66× faster |
| 3D vector squared length | pre-existing rows | 663.6 | 68.6 | 9.67× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 241,107.7 | 24,780.2 | 9.73× faster |
| 2D vector squared length | pre-existing rows | 667.0 | 67.1 | 9.94× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,000.0 | 1,500.0 | 10.00× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,565.2 | 950.0 | 10.07× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 287,635.9 | 28,480.5 | 10.10× faster |
| diagflat | 3 elements | 4,307.6 | 425.0 | 10.14× faster |
| squared length | 3 elements | 655.6 | 64.5 | 10.16× faster |
| linspace: dtype=bool | 8 samples | 6,015.0 | 580.1 | 10.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 22,970.2 | 2,190.0 | 10.49× faster |
| Output reuse: mean | 512 × 3, float64 | 11,900.2 | 1,130.1 | 10.53× faster |
| any | 1,024 elements | 2,205.5 | 208.5 | 10.58× faster |
| linspace: endpoint=False | 8 samples | 4,150.1 | 390.0 | 10.64× faster |
| Output reuse: prod | 512 × 3, float64 | 8,700.2 | 810.0 | 10.74× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 23,610.2 | 2,190.0 | 10.78× faster |
| allclose | 1,024 elements | 21,897.3 | 2,029.0 | 10.79× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,975.0 | 180.0 | 10.97× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 24,385.3 | 2,200.0 | 11.08× faster |
| linalg.det | 3 × 3 | 3,072.6 | 271.8 | 11.30× faster |
| determinant | 3 × 3 | 3,068.0 | 270.1 | 11.36× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,895.6 | 5,170.0 | 11.39× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,055.0 | 180.0 | 11.42× faster |
| linspace: retstep=True | 8 samples | 4,710.0 | 410.0 | 11.49× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,865.7 | 5,210.1 | 11.49× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,800.0 | 1,200.0 | 11.50× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 60,215.7 | 5,225.1 | 11.52× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,490.7 | 5,150.0 | 11.55× faster |
| roll | 1,024 elements | 7,446.6 | 638.5 | 11.66× faster |
| Output reuse: any | 512 × 3, float64 | 7,520.1 | 640.0 | 11.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,400.0 | 1,300.0 | 11.85× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,295.7 | 5,205.1 | 11.97× faster |
| amin | 3 elements | 1,289.9 | 107.6 | 11.99× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,200.0 | 1,100.0 | 12.00× faster |
| tile | 3 elements | 2,429.0 | 201.5 | 12.05× faster |
| sum | 3 elements | 1,313.5 | 108.7 | 12.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,135.7 | 5,120.0 | 12.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,400.5 | 1,100.0 | 12.18× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,180.0 | 260.0 | 12.23× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,170.0 | 340.0 | 12.26× faster |
| amax | 3 elements | 1,360.9 | 110.8 | 12.28× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,600.0 | 1,100.0 | 12.36× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,215.1 | 260.0 | 12.37× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 63,060.7 | 5,080.1 | 12.41× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,980.0 | 320.0 | 12.44× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 19,205.3 | 1,540.0 | 12.47× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,000.0 | 1,200.0 | 12.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,430.7 | 5,190.0 | 12.61× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 66,265.7 | 5,210.0 | 12.72× faster |
| argwhere | 3 elements | 2,071.4 | 159.8 | 12.96× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 67,065.8 | 5,170.1 | 12.97× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 66,610.7 | 5,130.0 | 12.98× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,300.0 | 1,100.0 | 13.00× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,385.1 | 260.0 | 13.02× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,305.0 | 175.0 | 13.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,500.0 | 1,100.0 | 13.18× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,550.5 | 1,100.0 | 13.23× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 400.0 | 13.25× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 69,775.7 | 5,200.1 | 13.42× faster |
| unravel index | 1,024 elements | 15,601.2 | 1,157.0 | 13.48× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,200.5 | 1,000.0 | 14.20× faster |
| 3D vector squared distance | pre-existing rows | 1,128.9 | 77.7 | 14.53× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,060.0 | 210.0 | 14.57× faster |
| nansum | 3 elements, finite/NaN | 4,294.6 | 291.5 | 14.73× faster |
| 3D vector length (norm) | pre-existing rows | 1,182.2 | 80.1 | 14.76× faster |
| 2D vector length (norm) | pre-existing rows | 1,162.4 | 78.7 | 14.77× faster |
| mean | 3 elements | 2,500.5 | 169.0 | 14.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,350.0 | 900.0 | 14.83× faster |
| squared distance | 3 elements | 1,121.1 | 74.2 | 15.11× faster |
| 2D vector squared distance | pre-existing rows | 1,127.2 | 74.5 | 15.13× faster |
| linalg.norm | 3 elements | 1,180.1 | 77.9 | 15.15× faster |
| all | 3 elements | 1,788.4 | 116.7 | 15.32× faster |
| normalize | 3 elements | 2,026.1 | 131.9 | 15.36× faster |
| random.randint | 3 elements | 4,432.1 | 286.5 | 15.47× faster |
| 3D vector normalization | pre-existing rows | 2,091.5 | 132.0 | 15.84× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,700.0 | 800.0 | 15.88× faster |
| 2D vector normalization | pre-existing rows | 2,085.8 | 130.9 | 15.93× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 800.0 | 16.12× faster |
| 3D vector distance | pre-existing rows | 1,800.0 | 110.7 | 16.26× faster |
| 2D vector distance | pre-existing rows | 1,796.7 | 110.0 | 16.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,200.5 | 800.0 | 16.50× faster |
| distance | 3 elements | 1,799.7 | 108.6 | 16.57× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,840.0 | 165.0 | 17.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 300.0 | 17.33× faster |
| roll | 3 elements | 6,604.1 | 381.0 | 17.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,900.0 | 800.0 | 17.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,150.0 | 800.0 | 17.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,300.0 | 800.0 | 17.88× faster |
| Output reuse: mean | 8 × 3, float64 | 4,430.0 | 245.1 | 18.07× faster |
| unique: return counts | 8 elements | 9,800.1 | 540.0 | 18.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,000.0 | 750.0 | 18.67× faster |
| Output reuse: var | 8 × 3, float64 | 10,515.2 | 560.0 | 18.78× faster |
| Arguments: unique equal nan | 8 elements | 9,655.2 | 510.0 | 18.93× faster |
| linspace | 3 elements | 4,632.5 | 244.4 | 18.95× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,450.1 | 180.0 | 19.17× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,510.2 | 910.1 | 19.24× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,700.0 | 600.0 | 19.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,050.0 | 600.0 | 20.08× faster |
| Output reuse: std | 8 × 3, float64 | 11,005.2 | 540.0 | 20.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,450.0 | 600.0 | 20.75× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,205.1 | 250.0 | 20.82× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,075.2 | 890.0 | 22.56× faster |
| Arguments: unique options | 8 elements | 20,440.4 | 900.1 | 22.71× faster |
| unique | 3 elements | 8,401.0 | 364.1 | 23.07× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,900.2 | 470.0 | 23.19× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,000.0 | 600.0 | 23.33× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,100.5 | 600.0 | 23.50× faster |
| nanmin | 3 elements, finite/NaN | 2,985.5 | 126.5 | 23.60× faster |
| nanmax | 3 elements, finite/NaN | 3,026.0 | 126.5 | 23.92× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,050.0 | 500.0 | 24.10× faster |
| Array protocol: contains | 3 int64 elements | 1,603.8 | 63.7 | 25.18× faster |
| Arguments: var correction | 8 × 3, float64 | 10,670.2 | 420.0 | 25.41× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,445.2 | 450.0 | 25.43× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,680.2 | 410.0 | 26.05× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,800.0 | 600.0 | 26.33× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,900.5 | 600.0 | 26.50× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,150.3 | 410.0 | 27.20× faster |
| Arguments: std correction | 8 × 3, float64 | 11,305.2 | 410.0 | 27.57× faster |
| isclose | 3 elements | 15,369.2 | 536.5 | 28.65× faster |
| std | 3 elements | 10,507.1 | 271.5 | 38.70× faster |
| unique: axis=0, return index | 8 × 2 | 37,015.4 | 835.0 | 44.33× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 48,571.0 | 1,010.0 | 48.09× faster |
| unique: axis=0, return counts | 8 × 2 | 43,230.5 | 870.0 | 49.69× faster |
| allclose | 3 elements | 17,380.7 | 327.0 | 53.15× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 58,645.7 | 1,100.0 | 53.31× faster |
| coplanar | 4 points | 22,926.8 | 401.0 | 57.17× faster |
| 3D vector cross product | pre-existing rows | 16,336.2 | 140.4 | 116.35× faster |
| cross | 3 elements | 16,488.5 | 138.4 | 119.14× faster |
| Array protocol: repr | 3 int64 elements | 22,985.2 | 92.7 | 247.95× faster |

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
